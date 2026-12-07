/// Coos and reports of the posts of others. Implementations throw a
/// `Failure` (see core/error/failures.dart) when the server rejects them.
abstract interface class PostDetailRepository {
  /// Adds the user's coo to [postId] when [cooed], removes it otherwise.
  Future<void> setCoo(String postId, {required bool cooed});

  /// Reports [postId] as not showing a pigeon. Reporting twice is a no-op.
  Future<void> report(String postId);
}
