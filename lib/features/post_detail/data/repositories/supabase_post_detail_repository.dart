import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/guard_remote.dart';
import '../../domain/repositories/post_detail_repository.dart';
import '../datasources/post_detail_remote_data_source.dart';

class const SupabasePostDetailRepository(
  final PostDetailRemoteDataSource _dataSource,
) implements PostDetailRepository {
  /// Postgres `unique_violation`: the coo or report already exists.
  static const _duplicate = '23505';

  @override
  Future<void> setCoo(String postId, {required bool cooed}) => _guard(
    () => cooed ? _dataSource.like(postId) : _dataSource.unlike(postId),
  );

  @override
  Future<void> report(String postId) =>
      _guard(() => _dataSource.report(postId));

  /// A duplicate means the coo or report is already there: done.
  Future<void> _guard(Future<void> Function() call) => guardRemote(() async {
    try {
      await call();
    } on PostgrestException catch (e) {
      if (e.code != _duplicate) rethrow;
    }
  });
}
