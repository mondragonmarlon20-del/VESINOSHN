import 'package:vecino_hn/features/feed/domain/daily_summary.dart';

abstract class DailySummaryRepository {
  Future<DailySummary?> fetchSummary({required String coloniaId});
}