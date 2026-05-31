import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_decision.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_repository.dart';
import 'package:vecino_hn/features/reports/domain/report_reputation_policy.dart';

final moderationRepositoryProvider = Provider<ModerationRepository>((ref) {
  return FirestoreModerationRepository(FirebaseFirestore.instance);
});

class FirestoreModerationRepository implements ModerationRepository {
  FirestoreModerationRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<void> resolveCase({
    required String queueId,
    required String postId,
    required String reportId,
    required String reviewerUid,
    required ModerationDecision decision,
  }) async {
    final queueDocument = _firestore.collection('moderation_queue').doc(queueId);
    final postDocument = _firestore.collection('posts').doc(postId);
    final reportDocument = _firestore.collection('reports').doc(reportId);
    final usersCollection = _firestore.collection('users');

    await _firestore.runTransaction((transaction) async {
      final queueSnapshot = await transaction.get(queueDocument);
      final queueData = queueSnapshot.data();
      if (queueData == null) {
        throw StateError('No se encontro el caso de moderacion.');
      }

      final postSnapshot = await transaction.get(postDocument);
      if (postSnapshot.data() == null) {
        throw StateError('No se encontro la publicacion moderada.');
      }

      final reportSnapshot = await transaction.get(reportDocument);
      final reportData = reportSnapshot.data();
      final reporterUid = reportData?['reporter_uid'] as String? ?? '';

      transaction.update(queueDocument, {
        'estado': decision.queueStatus,
        'reviewed_at': FieldValue.serverTimestamp(),
        'reviewed_by': reviewerUid,
      });

      transaction.update(reportDocument, {
        'estado': decision.reportStatus,
        'resolved_at': FieldValue.serverTimestamp(),
        'resolved_by': reviewerUid,
      });

      transaction.update(postDocument, {
        'estado': decision.postStatus,
        'moderado_manual': true,
        'updated_at': FieldValue.serverTimestamp(),
      });

      if (reporterUid.isNotEmpty) {
        final reporterSnapshot = await transaction.get(usersCollection.doc(reporterUid));
        final reporterData = reporterSnapshot.data();
        final currentScore = (reporterData?['reputacion_base'] as num?)?.toInt() ??
            ReportReputationPolicy.startingScore;
        final nextScore = const ReportReputationPolicy().nextScoreAfterModeration(
          currentScore: currentScore,
          decision: decision,
        );

        transaction.set(usersCollection.doc(reporterUid), {
          'uid': reporterUid,
          'reputacion_base': nextScore,
          'actualizado': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      final notifiedUid = queueData['uid'] as String? ?? '';
      if (notifiedUid.isNotEmpty) {
        final notificationDocument = _firestore.collection('notifications').doc();
        final postTitulo = queueData['post_titulo'] as String? ?? 'tu publicacion';
        final postData = postSnapshot.data() ?? const <String, dynamic>{};

        transaction.set(notificationDocument, {
          'uid': notifiedUid,
          'tipo': 'moderacion_resuelta',
          'post_id': postId,
          'colonia_id': postData['colonia_id'] as String?,
          'titulo': decision == ModerationDecision.hidePost
              ? 'Tu publicacion fue ocultada'
              : 'Tu publicacion sigue visible',
          'cuerpo': decision == ModerationDecision.hidePost
              ? 'Moderacion oculto "$postTitulo" despues de revisar un reporte.'
              : 'Moderacion reviso "$postTitulo" y decidio mantenerla visible.',
          'prioridad': decision == ModerationDecision.hidePost ? 'alta' : 'normal',
          'leida': false,
          'created_at': FieldValue.serverTimestamp(),
        });
      }
    });
  }
}