import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/feed/application/feed_state.dart';
import 'package:vecino_hn/features/feed/data/seed_feed_repository.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';
import 'package:vecino_hn/features/profile/data/colonia_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/pending_post.dart';

final feedProvider = AsyncNotifierProvider<FeedController, FeedState>(
  FeedController.new,
);

final focusedFeedPostProvider = FutureProvider.family<FeedPost?, String>((ref, postId) async {
  if (postId.isEmpty) {
    return null;
  }

  final session = await ref.watch(sessionControllerProvider.future);
  final ownColoniaId = session.coloniaId;
  if (ownColoniaId == null || ownColoniaId.isEmpty) {
    return null;
  }

  final colonia = await ref.read(coloniaRepositoryProvider).fetchById(ownColoniaId);
  return ref.read(feedRepositoryProvider).fetchPostById(
        postId: postId,
        ownColoniaId: ownColoniaId,
        neighborColoniaIds: colonia?.coloniasVecinas ?? const [],
      );
});

class FeedController extends AsyncNotifier<FeedState> {
  static const _pageSize = 20;

  @override
  Future<FeedState> build() async {
    final session = await ref.watch(sessionControllerProvider.future);
    final coloniaId = session.coloniaId;

    if (coloniaId == null || coloniaId.isEmpty) {
      return const FeedState(posts: [], hasMore: false);
    }

    final colonia = await ref.read(coloniaRepositoryProvider).fetchById(coloniaId);
    final repository = ref.watch(feedRepositoryProvider);
    final page = await repository.fetchFeed(
      ownColoniaId: coloniaId,
      neighborColoniaIds: colonia?.coloniasVecinas ?? const [],
      limit: _pageSize,
    );
    final pendingPosts = await _loadPendingPosts(
      authUid: session.authUid,
      ownColoniaId: coloniaId,
    );

    return FeedState(
      posts: [...pendingPosts, ...page.items],
      hasMore: page.hasMore,
      nextOwnCursor: page.nextOwnCursor,
      nextNeighborCursor: page.nextNeighborCursor,
    );
  }

  Future<void> loadMore() async {
    final currentState = state.valueOrNull;
    if (currentState == null || currentState.isLoadingMore || !currentState.hasMore) {
      return;
    }

    final session = await ref.read(sessionControllerProvider.future);
    final coloniaId = session.coloniaId;
    final lastPost = currentState.posts.isEmpty ? null : currentState.posts.last;

    if (coloniaId == null || coloniaId.isEmpty || lastPost == null) {
      return;
    }

    final colonia = await ref.read(coloniaRepositoryProvider).fetchById(coloniaId);

    state = AsyncData(
      currentState.copyWith(
        isLoadingMore: true,
        clearLoadMoreError: true,
      ),
    );

    try {
      final repository = ref.read(feedRepositoryProvider);
      final page = await repository.fetchFeed(
        ownColoniaId: coloniaId,
        neighborColoniaIds: colonia?.coloniasVecinas ?? const [],
        ownStartAfter: currentState.nextOwnCursor,
        neighborStartAfter: currentState.nextNeighborCursor,
        limit: _pageSize,
      );

      final pendingPosts = currentState.posts.where((post) => post.isPendingSync).toList();
      final publishedPosts = currentState.posts.where((post) => !post.isPendingSync).toList();

      state = AsyncData(
        currentState.copyWith(
          posts: [...pendingPosts, ...publishedPosts, ...page.items],
          hasMore: page.hasMore,
          nextOwnCursor: page.nextOwnCursor,
          nextNeighborCursor: page.nextNeighborCursor,
          isLoadingMore: false,
          clearLoadMoreError: true,
        ),
      );
    } catch (_) {
      state = AsyncData(
        currentState.copyWith(
          isLoadingMore: false,
          loadMoreError: 'No se pudieron cargar mas publicaciones.',
        ),
      );
    }
  }

  Future<List<FeedPost>> _loadPendingPosts({
    required String? authUid,
    required String ownColoniaId,
  }) async {
    if (authUid == null || authUid.isEmpty) {
      return const [];
    }

    final pendingPosts = await ref.read(pendingPostQueueProvider).listPending();
    final visiblePosts = pendingPosts
        .where((post) => post.input.uid == authUid)
        .where((post) => post.input.coloniaId == ownColoniaId)
        .toList()
      ..sort((left, right) => right.queuedAt.compareTo(left.queuedAt));

    return visiblePosts.map(_mapPendingPost).toList();
  }

  FeedPost _mapPendingPost(PendingPost post) {
    return FeedPost(
      id: 'pending:${post.localId}',
      coloniaId: post.input.coloniaId,
      coloniaNombre: post.input.coloniaNombre,
      tipo: _mapType(post.input.tipo),
      titulo: post.input.titulo,
      descripcion: post.input.texto,
      autor: post.input.autor,
      urgente: post.input.urgente,
      createdAt: post.queuedAt,
      createdAtLabel: _formatCreatedAt(post.queuedAt),
      status: FeedPostStatus.pendingSync,
      pendingLocalId: post.localId,
    );
  }

  FeedPostType _mapType(PostCategory tipo) {
    return switch (tipo) {
      PostCategory.alerta => FeedPostType.alerta,
      PostCategory.seguridad => FeedPostType.seguridad,
      PostCategory.recomienda => FeedPostType.recomienda,
      PostCategory.clasificado => FeedPostType.clasificado,
      PostCategory.comunidad => FeedPostType.comunidad,
    };
  }

  String _formatCreatedAt(DateTime createdAt) {
    final difference = DateTime.now().difference(createdAt);
    if (difference.inMinutes < 1) {
      return 'Ahora';
    }
    if (difference.inMinutes < 60) {
      return 'Hace ${difference.inMinutes} min';
    }
    if (difference.inHours < 24) {
      return 'Hace ${difference.inHours} h';
    }
    return 'Hace ${difference.inDays} d';
  }
}
