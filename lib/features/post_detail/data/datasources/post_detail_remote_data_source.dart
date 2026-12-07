import 'package:supabase_flutter/supabase_flutter.dart';

/// Throws `PostgrestException` when a call is rejected, e.g. by RLS on the
/// user's own or expired posts.
abstract interface class PostDetailRemoteDataSource {
  Future<void> like(String postId);
  Future<void> unlike(String postId);
  Future<void> report(String postId);
}

class const SupabasePostDetailDataSource(final SupabaseClient _client)
    implements PostDetailRemoteDataSource {
  // `user_id` defaults to auth.uid() and RLS limits deletes to own rows.
  @override
  Future<void> like(String postId) =>
      _client.from('likes').insert({'post_id': postId});

  @override
  Future<void> unlike(String postId) =>
      _client.from('likes').delete().eq('post_id', postId);

  @override
  Future<void> report(String postId) =>
      _client.from('reports').insert({'post_id': postId});
}
