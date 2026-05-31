import 'package:vecino_hn/features/feed/domain/feed_post.dart';

class FeedState {
  const FeedState({
    required this.posts,
    required this.hasMore,
    this.nextOwnCursor,
    this.nextNeighborCursor,
    this.isLoadingMore = false,
    this.loadMoreError,
  });

  final List<FeedPost> posts;
  final bool hasMore;
  final DateTime? nextOwnCursor;
  final DateTime? nextNeighborCursor;
  final bool isLoadingMore;
  final String? loadMoreError;

  FeedState copyWith({
    List<FeedPost>? posts,
    bool? hasMore,
    DateTime? nextOwnCursor,
    DateTime? nextNeighborCursor,
    bool keepOwnCursor = true,
    bool keepNeighborCursor = true,
    bool? isLoadingMore,
    String? loadMoreError,
    bool clearLoadMoreError = false,
  }) {
    return FeedState(
      posts: posts ?? this.posts,
      hasMore: hasMore ?? this.hasMore,
      nextOwnCursor: keepOwnCursor ? (nextOwnCursor ?? this.nextOwnCursor) : nextOwnCursor,
      nextNeighborCursor: keepNeighborCursor
          ? (nextNeighborCursor ?? this.nextNeighborCursor)
          : nextNeighborCursor,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      loadMoreError: clearLoadMoreError ? null : loadMoreError ?? this.loadMoreError,
    );
  }
}