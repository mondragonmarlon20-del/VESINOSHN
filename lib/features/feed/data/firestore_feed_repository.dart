import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:vecino_hn/features/feed/domain/feed_page.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';
import 'package:vecino_hn/features/feed/domain/feed_repository.dart';

class FirestoreFeedRepository implements FeedRepository {
  FirestoreFeedRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    final ownSnapshot = await _buildPostQuery(
      coloniaIds: [ownColoniaId],
      startAfter: ownStartAfter,
      limit: limit,
    ).get();

    final ownItems = ownSnapshot.docs.map(_mapDocument).toList();
    final needsNeighbors = ownItems.length < limit && neighborColoniaIds.isNotEmpty;
    final remaining = limit - ownItems.length;

    List<FeedPost> neighborItems = const [];
    QuerySnapshot<Map<String, dynamic>>? neighborSnapshot;
    if (needsNeighbors && remaining > 0) {
      neighborSnapshot = await _buildPostQuery(
        coloniaIds: neighborColoniaIds,
        startAfter: neighborStartAfter,
        limit: remaining,
      ).get();
      neighborItems = neighborSnapshot.docs.map(_mapDocument).toList();
    }

    final nextOwnCursor = ownItems.isEmpty ? ownStartAfter : ownItems.last.createdAt;
    final nextNeighborCursor = neighborItems.isEmpty ? neighborStartAfter : neighborItems.last.createdAt;
    final ownHasMore = ownItems.length == limit;
    final neighborHasMore = needsNeighbors && neighborItems.length == remaining;

    return FeedPage(
      items: [...ownItems, ...neighborItems],
      hasMore: ownHasMore || neighborHasMore,
      nextOwnCursor: nextOwnCursor,
      nextNeighborCursor: nextNeighborCursor,
    );
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    final snapshot = await _firestore.collection('posts').doc(postId).get();
    final data = snapshot.data();
    if (!snapshot.exists || data == null) {
      return null;
    }

    final estado = data['estado'] as String? ?? '';
    final coloniaId = data['colonia_id'] as String? ?? '';
    final visibleColonias = {ownColoniaId, ...neighborColoniaIds};
    if (estado != 'published' || !visibleColonias.contains(coloniaId)) {
      return null;
    }

    return _mapSnapshot(snapshot.id, data);
  }

  Query<Map<String, dynamic>> _buildPostQuery({
    required List<String> coloniaIds,
    required DateTime? startAfter,
    required int limit,
  }) {
    Query<Map<String, dynamic>> query = _firestore
        .collection('posts')
        .where('estado', isEqualTo: 'published')
        .orderBy('created_at', descending: true)
        .limit(limit);

    if (coloniaIds.length == 1) {
      query = query.where('colonia_id', isEqualTo: coloniaIds.single);
    } else {
      query = query.where('colonia_id', whereIn: coloniaIds);
    }

    if (startAfter != null) {
      query = query.startAfter([Timestamp.fromDate(startAfter)]);
    }

    return query;
  }

  FeedPost _mapDocument(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    return _mapSnapshot(doc.id, doc.data());
  }

  FeedPost _mapSnapshot(String id, Map<String, dynamic> data) {
    final createdAt = (data['created_at'] as Timestamp?)?.toDate();

    return FeedPost(
      id: id,
      coloniaId: data['colonia_id'] as String? ?? '',
      coloniaNombre: data['colonia_nombre'] as String? ?? 'Colonia',
      tipo: _mapType(data['tipo'] as String?),
      titulo: data['titulo'] as String? ?? 'Publicacion local',
      descripcion: data['texto'] as String? ?? '',
      autor: data['autor'] as String? ?? 'Vecino verificado',
      urgente: data['urgente'] as bool? ?? false,
      createdAt: createdAt ?? DateTime.fromMillisecondsSinceEpoch(0),
      createdAtLabel: _formatCreatedAt(createdAt),
    );
  }

  FeedPostType _mapType(String? value) {
    return switch (value) {
      'alerta' => FeedPostType.alerta,
      'seguridad' => FeedPostType.seguridad,
      'recomienda' => FeedPostType.recomienda,
      'clasificado' => FeedPostType.clasificado,
      _ => FeedPostType.comunidad,
    };
  }

  String _formatCreatedAt(DateTime? createdAt) {
    if (createdAt == null) {
      return 'Reciente';
    }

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
