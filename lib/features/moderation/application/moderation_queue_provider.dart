import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/moderation/application/moderation_access.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_queue_item.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_queue_repository.dart';

final moderationQueueRepositoryProvider = Provider<ModerationQueueRepository>((ref) {
  return FirestoreModerationQueueRepository(FirebaseFirestore.instance);
});

final moderationQueueProvider = FutureProvider.autoDispose<List<ModerationQueueItem>>((ref) async {
  final canModerate = await ref.watch(currentUserCanModerateProvider.future);

  if (!canModerate) {
    return const [];
  }

  try {
    return ref.watch(moderationQueueRepositoryProvider).fetchQueue();
  } on FirebaseException catch (error) {
    if (error.code == 'permission-denied' || error.code == 'failed-precondition') {
      return const [];
    }

    rethrow;
  }
});

class FirestoreModerationQueueRepository implements ModerationQueueRepository {
  FirestoreModerationQueueRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<List<ModerationQueueItem>> fetchQueue() async {
    final snapshot = await _firestore
        .collection('moderation_queue')
        .orderBy('created_at', descending: true)
        .limit(20)
        .get();

    return snapshot.docs.map(_mapModerationItem).toList();
  }
}

ModerationQueueItem _mapModerationItem(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
  final data = doc.data();
  final createdAt = (data['created_at'] as Timestamp?)?.toDate();

  return ModerationQueueItem(
    id: doc.id,
    postId: data['post_id'] as String? ?? '',
    uid: data['uid'] as String? ?? '',
    postTitulo: data['post_titulo'] as String? ?? 'Publicacion sin titulo',
    postResumen: data['post_resumen'] as String? ?? '',
    postAutor: data['post_autor'] as String? ?? 'Vecino local',
    coloniaNombre: data['colonia_nombre'] as String? ?? 'Colonia',
    motivoSistema: data['motivo_sistema'] as String? ?? 'otro',
    severidad: data['severidad'] as String? ?? 'baja',
    estado: data['estado'] as String? ?? 'pending_review',
    createdAtLabel: _formatCreatedAt(createdAt),
    reportId: data['report_id'] as String? ?? '',
    reportCount: (data['reportes_count'] as num?)?.toInt() ?? 1,
    lastReporterUid: data['last_reporter_uid'] as String? ?? '',
  );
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