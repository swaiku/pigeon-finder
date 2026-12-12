import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:pigeon_finder/core/error/failures.dart';
import 'package:pigeon_finder/features/map/data/datasources/location_data_source.dart';
import 'package:pigeon_finder/features/map/data/repositories/location_repository_impl.dart';
import 'package:pigeon_finder/features/post/domain/entities/new_post.dart';
import 'package:pigeon_finder/features/post/presentation/bloc/post_cubit.dart';

import '../../support/fake_detection_repository.dart';
import '../../support/fake_location_data_source.dart';
import '../../support/fake_post_repository.dart';
import '../../support/fake_telemetry_repository.dart';

class _DeniedLocation implements LocationDataSource {
  const _DeniedLocation();

  @override
  Future<LatLng> getCurrentPosition() async =>
      throw const PermissionFailure('denied');

  @override
  Future<LatLng> getApproximatePosition() => getCurrentPosition();

  @override
  Future<bool> requestPermission() async => false;

  @override
  Stream<LatLng> watchPosition() => const Stream.empty();
}

class _NoFixLocation extends _DeniedLocation {
  const _NoFixLocation();

  @override
  Future<LatLng> getCurrentPosition() async =>
      throw const LocationFailure('no fix');
}

void main() {
  late FakePostRepository posts;
  late FakeDetectionRepository detection;
  late FakeTelemetryRepository telemetry;

  PostCubit build({
    LocationDataSource location = const FakeLocationDataSource(),
  }) => PostCubit(
    posts: posts,
    location: LocationRepositoryImpl(location),
    detection: detection,
    telemetry: telemetry,
  );

  setUp(() {
    posts = FakePostRepository();
    detection = FakeDetectionRepository();
    telemetry = FakeTelemetryRepository();
  });

  test('prepare stores the user position', () async {
    final cubit = build();
    await cubit.prepare();
    expect(cubit.state.position, FakeLocationDataSource.position);
    expect(cubit.state.error, isNull);
  });

  test('publish sends the photo, position and description', () async {
    final cubit = build();
    await cubit.prepare();

    expect(
      await cubit.publish(photoPath: '/tmp/p.jpg', description: 'Hi'),
      isTrue,
    );
    expect(cubit.state.status, PostStatus.success);
    final post = posts.published.single;
    expect(post.photoPath, '/tmp/p.jpg');
    expect(post.description, 'Hi');
    expect(post.position, FakeLocationDataSource.position);
    expect(post.pigeonCount, 1);
  });

  test('publish locates the user when prepare was not called', () async {
    final cubit = build();
    expect(await cubit.publish(photoPath: '/tmp/p.jpg'), isTrue);
    expect(posts.published.single.position, FakeLocationDataSource.position);
  });

  test('a denied location blocks publishing', () async {
    final cubit = build(location: const _DeniedLocation());
    expect(await cubit.publish(photoPath: '/tmp/p.jpg'), isFalse);
    expect(cubit.state.error, PostError.locationDenied);
    expect(posts.published, isEmpty);
  });

  test('a missing GPS fix blocks publishing', () async {
    final cubit = build(location: const _NoFixLocation());
    expect(await cubit.publish(photoPath: '/tmp/p.jpg'), isFalse);
    expect(cubit.state.error, PostError.locationUnavailable);
  });

  for (final (failure, error) in <(Failure, PostError)>[
    (
      const RateLimitFailure('slow down', Duration(hours: 1)),
      PostError.rateLimited,
    ),
    (const NetworkFailure('offline'), PostError.network),
    (const PhotoTooLargeFailure('big'), PostError.tooLarge),
    (const ServerFailure('boom'), PostError.unknown),
  ]) {
    test('${failure.runtimeType} shows ${error.name}', () async {
      posts.failure = failure;
      final cubit = build();
      expect(await cubit.publish(photoPath: '/tmp/p.jpg'), isFalse);
      expect(cubit.state.status, PostStatus.failure);
      expect(cubit.state.error, error);
    });
  }

  test('dismissError clears the error', () async {
    posts.failure = const NetworkFailure('offline');
    final cubit = build();
    await cubit.publish(photoPath: '/tmp/p.jpg');
    cubit.dismissError();
    expect(cubit.state.error, isNull);
    expect(cubit.state.status, PostStatus.idle);
  });

  test('analyse stores the count and publish sends it', () async {
    detection.birds = 3;
    final cubit = build();
    await cubit.analyse('/tmp/p.jpg');
    expect(cubit.state.analysis, AnalysisStatus.done);
    expect(cubit.state.detection?.count, 3);
    await cubit.publish(photoPath: '/tmp/p.jpg');
    expect(posts.published.single.pigeonCount, 3);
  });

  test('a flock above the posts limit is published as the limit', () async {
    detection.birds = 27;
    final cubit = build();
    await cubit.analyse('/tmp/p.jpg');
    await cubit.publish(photoPath: '/tmp/p.jpg');
    expect(posts.published.single.pigeonCount, NewPost.maxPigeonCount);
  });

  test('a model failure shows as a failed analysis', () async {
    detection.failure = const ModelFailure('no GPU, no CPU');
    final cubit = build();
    await cubit.analyse('/tmp/p.jpg');
    expect(cubit.state.analysis, AnalysisStatus.failed);
    expect(cubit.state.detection, isNull);
  });

  test('retaking clears the count', () async {
    final cubit = build();
    await cubit.analyse('/tmp/p.jpg');
    cubit.dismissError();
    expect(cubit.state.analysis, AnalysisStatus.none);
    expect(cubit.state.detection, isNull);
  });

  test('each analysis goes to telemetry', () async {
    final cubit = build();
    await cubit.analyse('/tmp/p.jpg');
    expect(telemetry.inferences.single, cubit.state.detection);
  });

  test(
    'birds marked as not pigeons leave the count and the feedback says so',
    () async {
      detection.birds = 3;
      final cubit = build();
      await cubit.analyse('/tmp/p.jpg');
      cubit
        ..toggleNotPigeon(1)
        ..toggleNotPigeon(2)
        ..toggleNotPigeon(2); // unmarked again
      expect(cubit.state.pigeonCount, 2);
      await cubit.publish(photoPath: '/tmp/p.jpg');
      expect(posts.published.single.pigeonCount, 2);
      expect(telemetry.feedback.single.$2, {1});
    },
  );

  test('no feedback when publishing fails', () async {
    posts.failure = const NetworkFailure('offline');
    final cubit = build();
    await cubit.analyse('/tmp/p.jpg');
    await cubit.publish(photoPath: '/tmp/p.jpg');
    expect(telemetry.feedback, isEmpty);
  });

  test('a new photo clears the marks', () async {
    final cubit = build();
    await cubit.analyse('/tmp/p.jpg');
    cubit.toggleNotPigeon(0);
    await cubit.analyse('/tmp/q.jpg');
    expect(cubit.state.notPigeons, isEmpty);
  });
}
