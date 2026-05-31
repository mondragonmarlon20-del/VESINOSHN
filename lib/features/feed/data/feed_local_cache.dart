import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:vecino_hn/features/feed/domain/feed_page.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';

part 'feed_local_cache.g.dart';

final feedLocalCacheProvider = Provider<FeedLocalCache>((ref) {
  return const NoOpFeedLocalCache();
});

abstract class FeedLocalCache {
  Future<FeedPage?> fetchFeed({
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

  Future<void> saveFeedPage({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    required FeedPage page,
  });
}

class NoOpFeedLocalCache implements FeedLocalCache {
  const NoOpFeedLocalCache();

  @override
  Future<FeedPage?> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    return null;
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    return null;
  }

  @override
  Future<void> saveFeedPage({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    required FeedPage page,
  }) async {}
}

class IsarFeedLocalCache implements FeedLocalCache {
  IsarFeedLocalCache(this._isar);

  final Isar _isar;

  @override
  Future<FeedPage?> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    final scopeKey = _buildScopeKey(
      ownColoniaId: ownColoniaId,
      neighborColoniaIds: neighborColoniaIds,
    );

    final records = await _isar.cachedFeedPostRecords
        .filter()
        .scopeKeyEqualTo(scopeKey)
        .findAll();

    if (records.isEmpty) {
      return null;
    }

    final posts = records.map(_toDomain).toList()
      ..sort((left, right) {
        final leftRank = left.coloniaId == ownColoniaId ? 0 : 1;
        final rightRank = right.coloniaId == ownColoniaId ? 0 : 1;
        final rankCompare = leftRank.compareTo(rightRank);
        if (rankCompare != 0) {
          return rankCompare;
        }

        return right.createdAt.compareTo(left.createdAt);
      });

    final ownCandidates = posts
        .where((post) => post.coloniaId == ownColoniaId)
        .where((post) => ownStartAfter == null || post.createdAt.isBefore(ownStartAfter))
        .toList();
    final ownItems = ownCandidates.take(limit).toList();

    final remaining = limit - ownItems.length;
    final neighborCandidates = posts
        .where((post) => neighborColoniaIds.contains(post.coloniaId))
        .where((post) => neighborStartAfter == null || post.createdAt.isBefore(neighborStartAfter))
        .toList();
    final neighborItems = remaining > 0
        ? neighborCandidates.take(remaining).toList()
        : const <FeedPost>[];

    final items = [...ownItems, ...neighborItems];
    if (items.isEmpty) {
      return null;
    }

    return FeedPage(
      items: items,
      hasMore: ownCandidates.length > ownItems.length || neighborCandidates.length > neighborItems.length,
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
    final scopeKey = _buildScopeKey(
      ownColoniaId: ownColoniaId,
      neighborColoniaIds: neighborColoniaIds,
    );

    final record = await _isar.cachedFeedPostRecords
        .filter()
        .scopeKeyEqualTo(scopeKey)
        .postIdEqualTo(postId)
        .findFirst();

    if (record == null) {
      return null;
    }

    return _toDomain(record);
  }

  @override
  Future<void> saveFeedPage({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    required FeedPage page,
  }) async {
    if (page.items.isEmpty) {
      return;
    }

    final scopeKey = _buildScopeKey(
      ownColoniaId: ownColoniaId,
      neighborColoniaIds: neighborColoniaIds,
    );

    final records = page.items.map((post) {
      return CachedFeedPostRecord()
        ..scopedPostId = '$scopeKey::${post.id}'
        ..scopeKey = scopeKey
        ..postId = post.id
        ..coloniaId = post.coloniaId
        ..coloniaNombre = post.coloniaNombre
        ..tipo = post.tipo.name
        ..titulo = post.titulo
        ..descripcion = post.descripcion
        ..autor = post.autor
        ..urgente = post.urgente
        ..createdAt = post.createdAt
        ..createdAtLabel = post.createdAtLabel;
    }).toList();

    await _isar.writeTxn(() async {
      await _isar.cachedFeedPostRecords.putAll(records);
    });
  }

  FeedPost _toDomain(CachedFeedPostRecord record) {
    return FeedPost(
      id: record.postId,
      coloniaId: record.coloniaId,
      coloniaNombre: record.coloniaNombre,
      tipo: _mapType(record.tipo),
      titulo: record.titulo,
      descripcion: record.descripcion,
      autor: record.autor,
      urgente: record.urgente,
      createdAt: record.createdAt,
      createdAtLabel: record.createdAtLabel,
    );
  }

  FeedPostType _mapType(String value) {
    return FeedPostType.values.firstWhere(
      (type) => type.name == value,
      orElse: () => FeedPostType.comunidad,
    );
  }
}

String _buildScopeKey({
  required String ownColoniaId,
  required List<String> neighborColoniaIds,
}) {
  final sortedNeighbors = [...neighborColoniaIds]..sort();
  return '$ownColoniaId|${sortedNeighbors.join(',')}';
}

@collection
class CachedFeedPostRecord {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String scopedPostId;

  @Index()
  late String scopeKey;

  late String postId;
  late String coloniaId;
  late String coloniaNombre;
  late String tipo;
  late String titulo;
  late String descripcion;
  late String autor;
  late bool urgente;
  late DateTime createdAt;
  late String createdAtLabel;
}