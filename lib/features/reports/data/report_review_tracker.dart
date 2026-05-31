import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vecino_hn/features/reports/domain/pending_report_review.dart';

final reportReviewTrackerProvider = Provider<ReportReviewTracker>((ref) {
  return const NoOpReportReviewTracker();
});

abstract class ReportReviewTracker {
  Future<void> recordPendingReview(PendingReportReview review);
  Future<List<PendingReportReview>> listPendingReviews({required String uid});
  Future<void> dismissPendingReview({required String uid, required String postId});
  Future<void> dismissPendingReviews({required String uid, required Set<String> postIds});
}

class NoOpReportReviewTracker implements ReportReviewTracker {
  const NoOpReportReviewTracker();

  @override
  Future<void> dismissPendingReview({required String uid, required String postId}) async {}

  @override
  Future<void> dismissPendingReviews({required String uid, required Set<String> postIds}) async {}

  @override
  Future<List<PendingReportReview>> listPendingReviews({required String uid}) async {
    return const [];
  }

  @override
  Future<void> recordPendingReview(PendingReportReview review) async {}
}

class SharedPreferencesReportReviewTracker implements ReportReviewTracker {
  SharedPreferencesReportReviewTracker(this._preferences);

  final SharedPreferences _preferences;

  @override
  Future<void> recordPendingReview(PendingReportReview review) async {
    final key = _keyFor(review.uid);
    final items = _readItems(review.uid)
        .where((item) => item.postId != review.postId)
        .toList()
      ..insert(0, review);
    await _preferences.setString(key, jsonEncode(items.map((item) => item.toJson()).toList()));
  }

  @override
  Future<List<PendingReportReview>> listPendingReviews({required String uid}) async {
    return _readItems(uid);
  }

  @override
  Future<void> dismissPendingReview({required String uid, required String postId}) async {
    final remaining = _readItems(uid).where((item) => item.postId != postId).toList();
    final key = _keyFor(uid);
    if (remaining.isEmpty) {
      await _preferences.remove(key);
      return;
    }

    await _preferences.setString(
      key,
      jsonEncode(remaining.map((item) => item.toJson()).toList()),
    );
  }

  @override
  Future<void> dismissPendingReviews({required String uid, required Set<String> postIds}) async {
    if (postIds.isEmpty) {
      return;
    }

    final remaining = _readItems(uid).where((item) => !postIds.contains(item.postId)).toList();
    final key = _keyFor(uid);
    if (remaining.isEmpty) {
      await _preferences.remove(key);
      return;
    }

    await _preferences.setString(
      key,
      jsonEncode(remaining.map((item) => item.toJson()).toList()),
    );
  }

  List<PendingReportReview> _readItems(String uid) {
    final raw = _preferences.getString(_keyFor(uid));
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(PendingReportReview.fromJson)
          .whereType<PendingReportReview>()
          .toList();
    } catch (_) {
      return const [];
    }
  }

  String _keyFor(String uid) => 'report_review_tracker:$uid';
}