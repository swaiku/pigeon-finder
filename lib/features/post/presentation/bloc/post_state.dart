part of 'post_cubit.dart';

enum PostStatus { idle, locating, publishing, success, failure }

/// The on-device count of the photo being reviewed.
enum AnalysisStatus { none, running, done, failed }

enum PostError {
  locationDenied,
  locationUnavailable,
  network,
  rateLimited,
  tooLarge,
  unknown,
}

final class const PostState({
  final PostStatus status = PostStatus.idle,
  final LatLng? position,
  final PostError? error,
  final AnalysisStatus analysis = AnalysisStatus.none,
  final DetectionResult? detection,

  /// Birds the user marked as not a pigeon (indices in `detection.birds`).
  final Set<int> notPigeons = const {},
}) extends Equatable {
  /// Whether a publish is running.
  bool get isBusy => status == PostStatus.publishing;

  /// Pigeons left once the user's marks are taken out.
  int get pigeonCount => (detection?.count ?? 0) - notPigeons.length;

  PostState copyWith({
    PostStatus? status,
    LatLng? position,
    PostError? Function()? error,
    AnalysisStatus? analysis,
    DetectionResult? Function()? detection,
    Set<int>? notPigeons,
  }) => PostState(
    status: status ?? this.status,
    position: position ?? this.position,
    error: error != null ? error() : this.error,
    analysis: analysis ?? this.analysis,
    detection: detection != null ? detection() : this.detection,
    notPigeons: notPigeons ?? this.notPigeons,
  );

  @override
  List<Object?> get props => [
    status,
    position,
    error,
    analysis,
    detection,
    notPigeons,
  ];
}
