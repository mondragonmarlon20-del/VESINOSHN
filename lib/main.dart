import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vecino_hn/app/app.dart';
import 'package:vecino_hn/core/analytics/analytics_service.dart';
import 'package:vecino_hn/core/analytics/firebase_analytics_service.dart';
import 'package:vecino_hn/core/push/firebase_push_token_service.dart';
import 'package:vecino_hn/core/push/push_token_service.dart';
import 'package:vecino_hn/core/storage/isar_app_database.dart';
import 'package:vecino_hn/firebase_options.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/data/firebase_auth_service.dart';
import 'package:vecino_hn/features/auth/data/firebase_session_repository.dart';
import 'package:vecino_hn/features/auth/domain/auth_service.dart';
import 'package:vecino_hn/features/feed/data/daily_summary_local_cache.dart';
import 'package:vecino_hn/features/feed/data/feed_local_cache.dart';
import 'package:vecino_hn/features/notifications/data/firestore_notification_repository.dart';
import 'package:vecino_hn/features/profile/data/firestore_profile_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';
import 'package:vecino_hn/features/posts/data/isar_post_draft_repository.dart';
import 'package:vecino_hn/features/posts/data/alert_post_policy.dart';
import 'package:vecino_hn/features/reports/data/report_review_tracker.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (Firebase.apps.isNotEmpty) {
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }

  final firebaseAnalytics = FirebaseAnalytics.instance;
  await firebaseAnalytics.logAppOpen();
  final isar = await openAppDatabase();
  final preferences = await SharedPreferences.getInstance();

  final overrides = <Override>[
    analyticsServiceProvider.overrideWithValue(
      FirebaseAnalyticsService(firebaseAnalytics),
    ),
    authServiceProvider.overrideWithValue(
      FirebaseAuthService(FirebaseAuth.instance),
    ),
    sessionRepositoryProvider.overrideWithValue(
      FirebaseSessionRepository(
        FirestoreProfileRepository(FirebaseFirestore.instance),
        FirebaseAuth.instance,
        FirebasePushTokenService(FirebaseMessaging.instance),
      ),
    ),
    pushTokenServiceProvider.overrideWithValue(
      FirebasePushTokenService(FirebaseMessaging.instance),
    ),
    profileRepositoryProvider.overrideWithValue(
      FirestoreProfileRepository(FirebaseFirestore.instance),
    ),
    notificationRepositoryProvider.overrideWithValue(
      FirestoreNotificationRepository(FirebaseFirestore.instance),
    ),
    alertPostPolicyProvider.overrideWithValue(
      SharedPreferencesAlertPostPolicy(preferences),
    ),
    reportReviewTrackerProvider.overrideWithValue(
      SharedPreferencesReportReviewTracker(preferences),
    ),
  ];

  if (isar != null) {
    overrides.addAll([
      feedLocalCacheProvider.overrideWithValue(IsarFeedLocalCache(isar)),
      dailySummaryLocalCacheProvider.overrideWithValue(IsarDailySummaryLocalCache(isar)),
      pendingPostQueueProvider.overrideWithValue(IsarPendingPostQueue(isar)),
      postDraftRepositoryProvider.overrideWithValue(IsarPostDraftRepository(isar)),
    ]);
  }

  runApp(
    ProviderScope(
      overrides: overrides,
      child: const VecinoHNApp(),
    ),
  );
}
