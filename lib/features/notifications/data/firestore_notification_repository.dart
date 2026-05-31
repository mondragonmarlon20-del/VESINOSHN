import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/notifications/domain/app_notification.dart';
import 'package:vecino_hn/features/notifications/domain/notification_repository.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return const EmptyNotificationRepository();
});

class EmptyNotificationRepository implements NotificationRepository {
  const EmptyNotificationRepository();

  @override
  Future<List<AppNotification>> fetchNotifications({required String uid}) async {
    return const [];
  }

  @override
  Future<void> markAsRead({required String notificationId}) async {}

  @override
  Future<void> markAllAsRead({required String uid}) async {}
}

class FirestoreNotificationRepository implements NotificationRepository {
  FirestoreNotificationRepository(this._firestore);

  final FirebaseFirestore _firestore;
  static const _maxNotifications = 30;

  @override
  Future<List<AppNotification>> fetchNotifications({required String uid}) async {
    try {
      final snapshot = await _firestore
          .collection('notifications')
          .where('uid', isEqualTo: uid)
          .get();

      final items = snapshot.docs.map(_mapDocument).toList()
        ..sort((left, right) => right.createdAt.compareTo(left.createdAt));

      return items.take(_maxNotifications).toList();
    } on FirebaseException catch (error) {
      if (_isRecoverableReadError(error)) {
        return const [];
      }

      rethrow;
    }
  }

  @override
  Future<void> markAsRead({required String notificationId}) async {
    try {
      await _firestore.collection('notifications').doc(notificationId).update({
        'leida': true,
      });
    } on FirebaseException catch (error) {
      if (_isRecoverableReadError(error)) {
        return;
      }

      rethrow;
    }
  }

  @override
  Future<void> markAllAsRead({required String uid}) async {
    try {
      final snapshot = await _firestore
          .collection('notifications')
          .where('uid', isEqualTo: uid)
          .get();

      final unreadDocs = snapshot.docs
          .where((doc) => (doc.data()['leida'] as bool?) != true)
          .take(_maxNotifications)
          .toList();

      if (unreadDocs.isEmpty) {
        return;
      }

      final batch = _firestore.batch();
      for (final doc in unreadDocs) {
        batch.update(doc.reference, {'leida': true});
      }

      await batch.commit();
    } on FirebaseException catch (error) {
      if (_isRecoverableReadError(error)) {
        return;
      }

      rethrow;
    }
  }

  bool _isRecoverableReadError(FirebaseException error) {
    return error.code == 'failed-precondition' || error.code == 'permission-denied';
  }

  AppNotification _mapDocument(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    final createdAt = (data['created_at'] as Timestamp?)?.toDate() ?? DateTime.fromMillisecondsSinceEpoch(0);

    return AppNotification(
      id: doc.id,
      uid: data['uid'] as String? ?? '',
      tipo: data['tipo'] as String? ?? 'general',
      postId: data['post_id'] as String?,
      coloniaId: data['colonia_id'] as String?,
      titulo: data['titulo'] as String? ?? 'Notificacion',
      cuerpo: data['cuerpo'] as String? ?? '',
      prioridad: data['prioridad'] as String? ?? 'normal',
      leida: data['leida'] as bool? ?? false,
      createdAt: createdAt,
      createdAtLabel: _formatCreatedAt(createdAt),
    );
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