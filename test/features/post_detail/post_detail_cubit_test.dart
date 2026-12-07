import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:pigeon_finder/core/error/failures.dart';
import 'package:pigeon_finder/core/events/posts_changes.dart';
import 'package:pigeon_finder/features/map/domain/entities/map_post.dart';
import 'package:pigeon_finder/features/post_detail/presentation/bloc/post_detail_cubit.dart';

import '../../support/fake_post_detail_repository.dart';

final _post = MapPost(
  id: 'p1',
  user: 'bob',
  place: 'Lausanne',
  photoUrl: '',
  position: const LatLng(46.5, 6.6),
  createdAt: DateTime(2026),
  count: 2,
  points: 20,
  coos: 3,
  reports: 1,
);

void main() {
  late FakePostDetailRepository repo;
  late PostsChanges changes;
  late PostDetailCubit cubit;

  setUp(() {
    repo = FakePostDetailRepository();
    changes = PostsChanges();
    cubit = PostDetailCubit(post: _post, repository: repo, changes: changes);
  });

  tearDown(() => cubit.close());

  test('cooing saves the coo, counts it and signals the change', () async {
    final signalled = expectLater(changes.stream, emits(null));
    expect(await cubit.toggleCoo(), isTrue);
    expect(cubit.state.cooed, isTrue);
    expect(cubit.state.coos, 4);
    expect(repo.cooed, {'p1'});
    await signalled;

    expect(await cubit.toggleCoo(), isTrue);
    expect(cubit.state.coos, 3);
    expect(repo.cooed, isEmpty);
  });

  test('a rejected coo is undone', () async {
    repo.failure = const NetworkFailure('offline');
    expect(await cubit.toggleCoo(), isFalse);
    expect(
      cubit.state,
      const PostDetailState(coos: 3, cooed: false, reports: 1),
    );
  });

  test('reporting saves once and counts the report', () async {
    expect(await cubit.report(), isTrue);
    expect(await cubit.report(), isTrue);
    expect(cubit.state.reported, isTrue);
    expect(cubit.state.reports, 2);
    expect(repo.reported, {'p1'});
  });

  test('a rejected report leaves the post unreported', () async {
    repo.failure = const ServerFailure('rls');
    expect(await cubit.report(), isFalse);
    expect(cubit.state.reported, isFalse);
    expect(cubit.state.reports, 1);
  });
}
