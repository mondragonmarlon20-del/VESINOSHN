import 'package:vecino_hn/features/feed/domain/feed_page.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';

abstract class FeedRepository {
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  });

  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  });
}
