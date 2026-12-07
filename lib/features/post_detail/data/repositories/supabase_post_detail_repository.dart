import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/failures.dart';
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

  Future<void> _guard(Future<void> Function() call) async {
    try {
      await call();
    } on SocketException catch (e) {
      throw NetworkFailure(e.message);
    } on PostgrestException catch (e) {
      if (e.code == _duplicate) return;
      throw ServerFailure(e.message);
    } on Exception catch (e) {
      // Offline errors reach us wrapped in the http client's exception.
      throw NetworkFailure(e.toString());
    }
  }
}
