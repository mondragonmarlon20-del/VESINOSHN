import 'package:vecino_hn/features/reports/domain/create_report_input.dart';

class ReportFailure implements Exception {
  const ReportFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

abstract class ReportRepository {
  Future<void> createReport(CreateReportInput input);
}