import 'package:vecino_hn/features/reports/domain/report_reason.dart';

class ModerationQueueItem {
  const ModerationQueueItem({
    required this.id,
    required this.postId,
    required this.uid,
    required this.postTitulo,
    required this.postResumen,
    required this.postAutor,
    required this.coloniaNombre,
    required this.motivoSistema,
    required this.severidad,
    required this.estado,
    required this.createdAtLabel,
    required this.reportId,
    required this.reportCount,
    required this.lastReporterUid,
  });

  final String id;
  final String postId;
  final String uid;
  final String postTitulo;
  final String postResumen;
  final String postAutor;
  final String coloniaNombre;
  final String motivoSistema;
  final String severidad;
  final String estado;
  final String createdAtLabel;
  final String reportId;
  final int reportCount;
  final String lastReporterUid;

  ModerationQueueItem copyWith({
    String? estado,
    int? reportCount,
    String? motivoSistema,
    String? severidad,
    String? postResumen,
    String? createdAtLabel,
  }) {
    return ModerationQueueItem(
      id: id,
      postId: postId,
      uid: uid,
      postTitulo: postTitulo,
      postResumen: postResumen ?? this.postResumen,
      postAutor: postAutor,
      coloniaNombre: coloniaNombre,
      motivoSistema: motivoSistema ?? this.motivoSistema,
      severidad: severidad ?? this.severidad,
      estado: estado ?? this.estado,
      createdAtLabel: createdAtLabel ?? this.createdAtLabel,
      reportId: reportId,
      reportCount: reportCount ?? this.reportCount,
      lastReporterUid: lastReporterUid,
    );
  }

  String get severityLabel {
    return switch (severidad.trim().toLowerCase()) {
      'critica' => 'Critica',
      'alta' => 'Alta',
      'media' => 'Media',
      _ => 'Baja',
    };
  }

  String get statusLabel {
    return switch (estado.trim().toLowerCase()) {
      'hidden' => 'Oculto',
      'kept_visible' => 'Visible tras revision',
      _ => 'Pendiente de revision',
    };
  }

  String get motivoLabel {
    final normalized = motivoSistema.trim();
    for (final reason in ReportReason.values) {
      if (reason.name == normalized) {
        return reason.label;
      }
    }

    return 'Otro motivo';
  }

  String get reportCountLabel {
    return reportCount == 1 ? '1 reporte acumulado' : '$reportCount reportes acumulados';
  }
}