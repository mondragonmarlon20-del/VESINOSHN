import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:vecino_hn/features/feed/data/feed_local_cache.dart';
import 'package:vecino_hn/features/feed/data/firestore_feed_repository.dart';
import 'package:vecino_hn/features/feed/domain/feed_page.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';
import 'package:vecino_hn/features/feed/domain/feed_repository.dart';

final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  return HybridFeedRepository(
    remote: FirestoreFeedRepository(FirebaseFirestore.instance),
    fallback: SeedFeedRepository(),
    cache: ref.watch(feedLocalCacheProvider),
  );
});

class HybridFeedRepository implements FeedRepository {
  HybridFeedRepository({
    required this.remote,
    required this.fallback,
    required this.cache,
  });

  final FeedRepository remote;
  final FeedRepository fallback;
  final FeedLocalCache cache;

  @override
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    try {
      final page = await remote.fetchFeed(
        ownColoniaId: ownColoniaId,
        neighborColoniaIds: neighborColoniaIds,
        ownStartAfter: ownStartAfter,
        neighborStartAfter: neighborStartAfter,
        limit: limit,
      );

      await cache.saveFeedPage(
        ownColoniaId: ownColoniaId,
        neighborColoniaIds: neighborColoniaIds,
        page: page,
      );

      return page;
    } on FirebaseException catch (error) {
      if (!_isRecoverableReadError(error)) {
        rethrow;
      }

      final cachedPage = await cache.fetchFeed(
        ownColoniaId: ownColoniaId,
        neighborColoniaIds: neighborColoniaIds,
        ownStartAfter: ownStartAfter,
        neighborStartAfter: neighborStartAfter,
        limit: limit,
      );
      if (cachedPage != null && cachedPage.items.isNotEmpty) {
        return cachedPage;
      }

      final isInitialPage = ownStartAfter == null && neighborStartAfter == null;
      if (isInitialPage) {
        return fallback.fetchFeed(
          ownColoniaId: ownColoniaId,
          neighborColoniaIds: neighborColoniaIds,
          limit: limit,
        );
      }

      return FeedPage(
        items: const [],
        hasMore: false,
        nextOwnCursor: ownStartAfter,
        nextNeighborCursor: neighborStartAfter,
      );
    }
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    try {
      final post = await remote.fetchPostById(
        postId: postId,
        ownColoniaId: ownColoniaId,
        neighborColoniaIds: neighborColoniaIds,
      );
      if (post != null) {
        await cache.saveFeedPage(
          ownColoniaId: ownColoniaId,
          neighborColoniaIds: neighborColoniaIds,
          page: FeedPage(items: [post], hasMore: false),
        );
      }
      return post;
    } on FirebaseException catch (error) {
      if (!_isRecoverableReadError(error)) {
        rethrow;
      }

      final cachedPost = await cache.fetchPostById(
        postId: postId,
        ownColoniaId: ownColoniaId,
        neighborColoniaIds: neighborColoniaIds,
      );
      if (cachedPost != null) {
        return cachedPost;
      }

      return fallback.fetchPostById(
        postId: postId,
        ownColoniaId: ownColoniaId,
        neighborColoniaIds: neighborColoniaIds,
      );
    }
  }

  bool _isRecoverableReadError(FirebaseException error) {
    return error.code == 'permission-denied' || error.code == 'failed-precondition';
  }
}

class SeedFeedRepository implements FeedRepository {
  static final _posts = [
    FeedPost(
      id: '1',
      coloniaId: 'bo_el_centro',
      coloniaNombre: 'Bo. El Centro',
      tipo: FeedPostType.alerta,
      titulo: 'Corte de agua manana',
      descripcion: 'Se reporta suspension de agua desde las 8:00 a.m. por reparacion de tuberia principal.',
      autor: 'Comite de agua',
      urgente: true,
      createdAt: DateTime(2026, 5, 24, 7, 40),
      createdAtLabel: 'Hace 20 min',
    ),
    FeedPost(
      id: '2',
      coloniaId: 'bo_el_centro',
      coloniaNombre: 'Bo. El Centro',
      tipo: FeedPostType.seguridad,
      titulo: 'Robo reportado anoche',
      descripcion: 'Vecinos reportan robo de motocicleta en la calle principal. Mantener portones cerrados.',
      autor: 'Carlos - Bo. El Centro',
      urgente: true,
      createdAt: DateTime(2026, 5, 24, 7, 0),
      createdAtLabel: 'Hace 1 h',
    ),
    FeedPost(
      id: '3',
      coloniaId: 'bo_el_centro',
      coloniaNombre: 'Bo. El Centro',
      tipo: FeedPostType.recomienda,
      titulo: 'Tamales desde las 5 p.m.',
      descripcion: 'Venta de tamales caseros frente al parque. Encargos por la tarde.',
      autor: 'Dona Marta - Bo. El Centro',
      urgente: false,
      createdAt: DateTime(2026, 5, 24, 6, 0),
      createdAtLabel: 'Hace 2 h',
    ),
    FeedPost(
      id: '4',
      coloniaId: 'bo_san_rafael',
      coloniaNombre: 'Bo. San Rafael',
      tipo: FeedPostType.comunidad,
      titulo: 'Jornada de limpieza el sabado',
      descripcion: 'Se convoca a vecinos para limpiar cunetas y areas comunes desde las 7:00 a.m.',
      autor: 'Patronato - Bo. San Rafael',
      urgente: false,
      createdAt: DateTime(2026, 5, 24, 7, 25),
      createdAtLabel: 'Hace 35 min',
    ),
    FeedPost(
      id: '5',
      coloniaId: 'bo_san_rafael',
      coloniaNombre: 'Bo. San Rafael',
      tipo: FeedPostType.clasificado,
      titulo: 'Se vende refrigeradora usada',
      descripcion: 'En buen estado y con envio local. Precio negociable.',
      autor: 'Ana - Bo. San Rafael',
      urgente: false,
      createdAt: DateTime(2026, 5, 24, 4, 55),
      createdAtLabel: 'Hace 3 h',
    ),
    FeedPost(
      id: '6',
      coloniaId: 'bo_las_flores',
      coloniaNombre: 'Bo. Las Flores',
      tipo: FeedPostType.alerta,
      titulo: 'Accidente en la salida a Danli',
      descripcion: 'Precaucion al circular. Hay congestion y presencia de vecinos apoyando el paso.',
      autor: 'Luis - Bo. Las Flores',
      urgente: true,
      createdAt: DateTime(2026, 5, 24, 7, 50),
      createdAtLabel: 'Hace 10 min',
    ),
  ];

  @override
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    final ownItems = _posts
        .where((post) => post.coloniaId == ownColoniaId)
        .where((post) => ownStartAfter == null || post.createdAt.isBefore(ownStartAfter))
        .take(limit)
        .toList();

    final remaining = limit - ownItems.length;
    final neighborItems = remaining > 0
        ? _posts
            .where((post) => neighborColoniaIds.contains(post.coloniaId))
            .where((post) => neighborStartAfter == null || post.createdAt.isBefore(neighborStartAfter))
            .take(remaining)
            .toList()
        : const <FeedPost>[];

    return FeedPage(
      items: [...ownItems, ...neighborItems],
      hasMore: ownItems.length == limit || neighborItems.length == remaining,
      nextOwnCursor: ownItems.isEmpty ? ownStartAfter : ownItems.last.createdAt,
      nextNeighborCursor: neighborItems.isEmpty ? neighborStartAfter : neighborItems.last.createdAt,
    );
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    final visibleColonias = {ownColoniaId, ...neighborColoniaIds};
    for (final post in _posts) {
      if (post.id == postId && visibleColonias.contains(post.coloniaId)) {
        return post;
      }
    }

    return null;
  }
}
