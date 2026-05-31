import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/feed/data/firestore_daily_summary_repository.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary.dart';

final dailySummaryProvider = FutureProvider<DailySummary?>((ref) async {
  final session = await ref.watch(sessionControllerProvider.future);
  final coloniaId = session.coloniaId;

  if (coloniaId == null || coloniaId.isEmpty) {
    return null;
  }

  final repository = ref.watch(dailySummaryRepositoryProvider);
  return repository.fetchSummary(coloniaId: coloniaId);
});