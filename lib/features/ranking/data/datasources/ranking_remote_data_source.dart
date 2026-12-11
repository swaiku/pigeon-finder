import 'package:supabase_flutter/supabase_flutter.dart';

/// Throws `PostgrestException` when a call is rejected.
abstract interface class RankingRemoteDataSource {
  /// Rows of the `leaderboard` RPC.
  Future<List<Map<String, dynamic>>> leaderboard({
    required String scope,
    String? countryCode,
    required int limit,
  });

  /// `city` of the user's latest visible post, null without one.
  Future<String?> latestPostCity();
}

class const SupabaseRankingDataSource(final SupabaseClient _client)
    implements RankingRemoteDataSource {
  @override
  Future<List<Map<String, dynamic>>> leaderboard({
    required String scope,
    String? countryCode,
    required int limit,
  }) async {
    final rows = await _client.rpc<List<dynamic>>(
      'leaderboard',
      params: {'scope': scope, 'country_iso': ?countryCode, 'lim': limit},
    );
    return rows.cast<Map<String, dynamic>>();
  }

  @override
  Future<String?> latestPostCity() async {
    final row = await _client
        .from('posts')
        .select('city')
        .eq('user_id', _client.auth.currentUser!.id)
        .isFilter('hidden_at', null)
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();
    return row?['city'] as String?;
  }
}
