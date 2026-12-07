part of 'post_detail_cubit.dart';

final class const PostDetailState({
  required final int coos,
  required final bool cooed,
  required final int reports,
  final bool reported = false,

  /// A coo is being saved.
  final bool busy = false,
}) extends Equatable {
  PostDetailState copyWith({
    int? coos,
    bool? cooed,
    int? reports,
    bool? reported,
    bool? busy,
  }) => PostDetailState(
    coos: coos ?? this.coos,
    cooed: cooed ?? this.cooed,
    reports: reports ?? this.reports,
    reported: reported ?? this.reported,
    busy: busy ?? this.busy,
  );

  @override
  List<Object?> get props => [coos, cooed, reports, reported, busy];
}
