import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/admin/domain/admin_audit_log_entry.dart';
import 'package:vecino_hn/features/admin/domain/admin_audit_log_repository.dart';

final adminAuditLogRepositoryProvider = Provider<AdminAuditLogRepository>((ref) {
  return FirestoreAdminAuditLogRepository(FirebaseFirestore.instance);
});

class FirestoreAdminAuditLogRepository implements AdminAuditLogRepository {
  FirestoreAdminAuditLogRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<List<AdminAuditLogEntry>> fetchRecentActions({int limit = 10}) async {
    final snapshot = await _firestore
        .collection('admin_audit_logs')
        .orderBy('created_at', descending: true)
        .limit(limit)
        .get();

    return snapshot.docs.map(_mapDocument).toList();
  }

  @override
  Future<void> recordAction({
    required String actorUid,
    required String action,
    required String targetUid,
    required String targetType,
    required String summary,
    Map<String, Object?> details = const {},
  }) async {
    await _firestore.collection('admin_audit_logs').add({
      'actor_uid': actorUid,
      'action': action,
      'target_uid': targetUid,
      'target_type': targetType,
      'summary': summary,
      'details': details,
      'created_at': FieldValue.serverTimestamp(),
    });
  }

  AdminAuditLogEntry _mapDocument(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    return AdminAuditLogEntry(
      id: doc.id,
      actorUid: data['actor_uid'] as String? ?? '',
      action: data['action'] as String? ?? '',
      targetUid: data['target_uid'] as String? ?? '',
      targetType: data['target_type'] as String? ?? '',
      summary: data['summary'] as String? ?? 'Accion administrativa',
      createdAt: (data['created_at'] as Timestamp?)?.toDate() ?? DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
