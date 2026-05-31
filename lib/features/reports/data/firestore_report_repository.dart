import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/reports/domain/create_report_input.dart';
import 'package:vecino_hn/features/reports/domain/report_reason.dart';
import 'package:vecino_hn/features/reports/domain/report_reputation_policy.dart';
import 'package:vecino_hn/features/reports/domain/report_repository.dart';

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  return FirestoreReportRepository(FirebaseFirestore.instance);
});

class FirestoreReportRepository implements ReportRepository {
  FirestoreReportRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<void> createReport(CreateReportInput input) async {
    final postDocument = _firestore.collection('posts').doc(input.postId);
    final reportId = _reportIdFor(input.postId, input.reporterUid);
    final reportDocument = _firestore.collection('reports').doc(reportId);
    final moderationDocument = _firestore
        .collection('moderation_queue')
        .doc(reportId);
    final reporterDocument = _firestore.collection('users').doc(input.reporterUid);

    await _firestore.runTransaction((transaction) async {
      final postSnapshot = await transaction.get(postDocument);
      final postData = postSnapshot.data();
      if (postData == null) {
        throw const ReportFailure('No se encontro la publicacion reportada.');
      }

      final reporterSnapshot = await transaction.get(reporterDocument);
      final reporterData = reporterSnapshot.data();
      final reputationBase = (reporterData?['reputacion_base'] as num?)?.toInt() ??
          ReportReputationPolicy.startingScore;
      if (!const ReportReputationPolicy().canReport(reputationBase)) {
        throw const ReportFailure('Tu cuenta tiene reportes limitados por actividad previa.');
      }

      final existingReport = await transaction.get(reportDocument);
      if (existingReport.data() != null) {
        throw const ReportFailure('Ya reportaste esta publicacion.');
      }

      final currentReports = (postData['reportes_count'] as num?)?.toInt() ?? 0;
      final nextReports = currentReports + 1;
      final currentEstado = postData['estado'] as String? ?? 'published';
      final severity = _severityFor(input.motivo);
      final nextEstado = currentEstado == 'under_review' ||
              _shouldMoveToUnderReview(nextReports: nextReports, severity: severity)
          ? 'under_review'
          : currentEstado;

      transaction.set(reportDocument, {
        'post_id': input.postId,
        'reporter_uid': input.reporterUid,
        'motivo': input.motivo.name,
        'descripcion': input.descripcion?.trim(),
        'estado': 'pending',
        'queue_id': moderationDocument.id,
        'created_at': FieldValue.serverTimestamp(),
        'resolved_at': null,
        'resolved_by': null,
      });

      transaction.set(moderationDocument, {
        'post_id': input.postId,
        'uid': postData['uid'] as String? ?? '',
        'post_titulo': postData['titulo'] as String? ?? 'Publicacion local',
        'post_resumen': _previewText(postData['texto'] as String?),
        'post_autor': postData['autor'] as String? ?? 'Vecino local',
        'colonia_nombre': postData['colonia_nombre'] as String? ?? 'Colonia',
        'reportes_count': nextReports,
        'last_reporter_uid': input.reporterUid,
        'motivo_sistema': input.motivo.name,
        'severidad': severity,
        'estado': 'pending_review',
        'report_id': reportDocument.id,
        'created_at': FieldValue.serverTimestamp(),
        'reviewed_at': null,
        'reviewed_by': null,
      });

      transaction.update(postDocument, {
        'reportes_count': nextReports,
        'estado': nextEstado,
      });
    });
  }

  String _severityFor(ReportReason motivo) {
    switch (motivo) {
      case ReportReason.spam:
        return 'media';
      case ReportReason.informacionFalsa:
        return 'alta';
      case ReportReason.lenguajeOfensivo:
        return 'media';
      case ReportReason.contenidoPeligroso:
        return 'critica';
      case ReportReason.otro:
        return 'baja';
    }
  }

  bool _shouldMoveToUnderReview({
    required int nextReports,
    required String severity,
  }) {
    return nextReports >= 1;
  }

  String _reportIdFor(String postId, String reporterUid) {
    return '${postId}__$reporterUid';
  }

  String _previewText(String? text) {
    final normalized = text?.trim() ?? '';
    if (normalized.isEmpty) {
      return '';
    }

    if (normalized.length <= 140) {
      return normalized;
    }

    return '${normalized.substring(0, 140)}...';
  }
}