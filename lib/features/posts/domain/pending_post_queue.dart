import 'package:vecino_hn/features/posts/domain/pending_post.dart';

abstract class PendingPostQueue {
  Future<void> enqueue(PendingPost post);

  Future<List<PendingPost>> listPending();

  Future<void> remove(String localId);
}