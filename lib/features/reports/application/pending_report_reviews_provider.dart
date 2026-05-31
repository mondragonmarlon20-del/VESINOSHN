import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/reports/data/report_review_tracker.dart';
import 'package:vecino_hn/features/reports/domain/pending_report_review.dart';

final pendingReportReviewsProvider = FutureProvider<List<PendingReportReview>>((ref) async {
  final session = await ref.watch(sessionControllerProvider.future);
  final uid = session.authUid;
  if (uid == null || uid.isEmpty) {
    return const [];
  }

  return ref.watch(reportReviewTrackerProvider).listPendingReviews(uid: uid);
});