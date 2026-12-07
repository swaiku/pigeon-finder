import 'package:pigeon_finder/core/error/failures.dart';
import 'package:pigeon_finder/features/post_detail/domain/repositories/post_detail_repository.dart';

class FakePostDetailRepository implements PostDetailRepository {
  /// When set, every call throws it.
  Failure? failure;
  final cooed = <String>{};
  final reported = <String>{};

  @override
  Future<void> setCoo(String postId, {required bool cooed}) async {
    if (failure case final f?) throw f;
    cooed ? this.cooed.add(postId) : this.cooed.remove(postId);
  }

  @override
  Future<void> report(String postId) async {
    if (failure case final f?) throw f;
    reported.add(postId);
  }
}
