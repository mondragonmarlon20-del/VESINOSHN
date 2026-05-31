import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/feed/data/feed_local_cache.dart';
import 'package:vecino_hn/features/feed/data/seed_feed_repository.dart';
import 'package:vecino_hn/features/feed/domain/feed_page.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';
import 'package:vecino_hn/features/feed/domain/feed_repository.dart';

void main() {
  test('falls back to seed feed on initial recoverable Firestore error', () async {
    final repository = HybridFeedRepository(
      remote: _FailingFeedRepository('permission-denied'),
      fallback: SeedFeedRepository(),
      cache: const NoOpFeedLocalCache(),
    );

    final page = await repository.fetchFeed(
      ownColoniaId: 'bo_el_centro',
      neighborColoniaIds: const ['bo_san_rafael', 'bo_las_flores'],
    );

    expect(page.items, isNotEmpty);
    expect(page.items.first.coloniaId, 'bo_el_centro');
  });

  test('stops pagination safely on recoverable Firestore error', () async {
    final repository = HybridFeedRepository(
      remote: _FailingFeedRepository('failed-precondition'),
      fallback: SeedFeedRepository(),
      cache: const NoOpFeedLocalCache(),
    );

    final page = await repository.fetchFeed(
      ownColoniaId: 'bo_el_centro',
      neighborColoniaIds: const ['bo_san_rafael'],
      ownStartAfter: DateTime(2026, 5, 24, 10),
      neighborStartAfter: DateTime(2026, 5, 24, 10),
    );

    expect(page.items, isEmpty);
    expect(page.hasMore, isFalse);
  });

  test('stores remote feed in cache after successful read', () async {
    final cache = _FakeFeedLocalCache();
    final page = FeedPage(
      items: [
        FeedPost(
          id: 'remote-1',
          coloniaId: 'bo_el_centro',
          coloniaNombre: 'Bo. El Centro',
          tipo: FeedPostType.alerta,
          titulo: 'Alerta',
          descripcion: 'Texto',
          autor: 'Admin',
          urgente: true,
          createdAt: DateTime(2026, 5, 25, 8),
          createdAtLabel: 'Ahora',
        ),
      ],
      hasMore: false,
      nextOwnCursor: DateTime(2026, 5, 25, 8),
    );

    final repository = HybridFeedRepository(
      remote: _StaticFeedRepository(page),
      fallback: SeedFeedRepository(),
      cache: cache,
    );

    final result = await repository.fetchFeed(ownColoniaId: 'bo_el_centro');

    expect(result.items.single.id, 'remote-1');
    expect(cache.savedPage?.items.single.id, 'remote-1');
  });

  test('uses cached feed before seed fallback on recoverable error', () async {
    final cache = _FakeFeedLocalCache(
      cachedPage: FeedPage(
        items: [
          FeedPost(
            id: 'cached-1',
            coloniaId: 'bo_el_centro',
            coloniaNombre: 'Bo. El Centro',
            tipo: FeedPostType.seguridad,
            titulo: 'Cache',
            descripcion: 'Offline',
            autor: 'Vecino',
            urgente: false,
            createdAt: DateTime(2026, 5, 25, 7),
            createdAtLabel: 'Hace 1 h',
          ),
        ],
        hasMore: false,
        nextOwnCursor: DateTime(2026, 5, 25, 7),
      ),
    );

    final repository = HybridFeedRepository(
      remote: _FailingFeedRepository('permission-denied'),
      fallback: SeedFeedRepository(),
      cache: cache,
    );

    final result = await repository.fetchFeed(ownColoniaId: 'bo_el_centro');

    expect(result.items.single.id, 'cached-1');
  });

  test('fetches focused post from cache on recoverable error', () async {
    final cache = _FakeFeedLocalCache(
      cachedPost: FeedPost(
        id: 'cached-focus',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.alerta,
        titulo: 'Alerta cache',
        descripcion: 'Disponible aunque no venga en la primera pagina.',
        autor: 'Vecino',
        urgente: true,
        createdAt: DateTime(2026, 5, 25, 7),
        createdAtLabel: 'Hace 1 h',
      ),
    );

    final repository = HybridFeedRepository(
      remote: _FailingFeedRepository('permission-denied'),
      fallback: SeedFeedRepository(),
      cache: cache,
    );

    final result = await repository.fetchPostById(
      postId: 'cached-focus',
      ownColoniaId: 'bo_el_centro',
    );

    expect(result?.id, 'cached-focus');
  });
}

class _FailingFeedRepository implements FeedRepository {
  const _FailingFeedRepository(this.code);

  final String code;

  @override
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    throw FirebaseException(plugin: 'cloud_firestore', code: code);
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    throw FirebaseException(plugin: 'cloud_firestore', code: code);
  }
}

class _StaticFeedRepository implements FeedRepository {
  const _StaticFeedRepository(this.page);

  final FeedPage page;

  @override
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    return page;
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    for (final item in page.items) {
      if (item.id == postId) {
        return item;
      }
    }

    return null;
  }
}

class _FakeFeedLocalCache implements FeedLocalCache {
  _FakeFeedLocalCache({this.cachedPage, this.cachedPost});

  FeedPage? cachedPage;
  FeedPost? cachedPost;
  FeedPage? savedPage;

  @override
  Future<FeedPage?> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    return cachedPage;
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    return cachedPost;
  }

  @override
  Future<void> saveFeedPage({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    required FeedPage page,
  }) async {
    savedPage = page;
  }
}