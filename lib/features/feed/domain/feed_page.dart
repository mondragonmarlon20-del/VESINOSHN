import 'package:vecino_hn/features/feed/domain/feed_post.dart';

class FeedPage {
  const FeedPage({
    required this.items,
    required this.hasMore,
    this.nextOwnCursor,
    this.nextNeighborCursor,
  });

  final List<FeedPost> items;
  final bool hasMore;
  final DateTime? nextOwnCursor;
  final DateTime? nextNeighborCursor;
}