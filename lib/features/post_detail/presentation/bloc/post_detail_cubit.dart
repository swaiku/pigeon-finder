import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/events/posts_changes.dart';
import '../../../map/domain/entities/map_post.dart';
import '../../domain/repositories/post_detail_repository.dart';

part 'post_detail_state.dart';

/// Coo and report actions of one post. The coo shows at once and is undone
/// when the server rejects it; [PostsChanges] then refreshes counts and
/// scores elsewhere.
class PostDetailCubit extends Cubit<PostDetailState> {
  PostDetailCubit({
    required MapPost post,
    required this._repository,
    this._changes,
  }) : _postId = post.id,
       super(
         PostDetailState(
           coos: post.coos,
           cooed: post.likedByMe,
           reports: post.reports,
         ),
       );

  final String _postId;
  final PostDetailRepository _repository;
  final PostsChanges? _changes;

  /// Whether the coo was saved. Taps while one is in flight are ignored.
  Future<bool> toggleCoo() async {
    if (state.busy) return true;
    final before = state;
    final cooed = !before.cooed;
    emit(
      before.copyWith(
        cooed: cooed,
        coos: before.coos + (cooed ? 1 : -1),
        busy: true,
      ),
    );
    try {
      await _repository.setCoo(_postId, cooed: cooed);
      if (!isClosed) emit(state.copyWith(busy: false));
      _changes?.notify();
      return true;
    } on Failure catch (e) {
      debugPrint('Cooing failed: ${e.message}');
      if (!isClosed) emit(before);
      return false;
    }
  }

  /// Whether the report was saved.
  Future<bool> report() async {
    if (state.reported) return true;
    try {
      await _repository.report(_postId);
      if (!isClosed) {
        emit(state.copyWith(reported: true, reports: state.reports + 1));
      }
      _changes?.notify();
      return true;
    } on Failure catch (e) {
      debugPrint('Reporting failed: ${e.message}');
      return false;
    }
  }
}
