import 'package:vecino_hn/features/reports/domain/report_reason.dart';

class CreateReportInput {
  const CreateReportInput({
    required this.postId,
    required this.reporterUid,
    required this.motivo,
    this.descripcion,
  });

  final String postId;
  final String reporterUid;
  final ReportReason motivo;
  final String? descripcion;
}