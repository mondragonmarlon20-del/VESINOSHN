import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:vecino_hn/app/router.dart';
import 'package:vecino_hn/core/analytics/analytics_service.dart';
import 'package:vecino_hn/core/analytics/analytics_events.dart';
import 'package:vecino_hn/core/push/push_open_payload.dart';
import 'package:vecino_hn/core/push/push_token_service.dart';
import 'package:vecino_hn/core/theme/app_theme.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/feed/application/feed_provider.dart';
import 'package:vecino_hn/features/notifications/application/notifications_provider.dart';
import 'package:vecino_hn/features/profile/data/firestore_profile_repository.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';

class VecinoHNApp extends ConsumerStatefulWidget {
  const VecinoHNApp({super.key});

  @override
  ConsumerState<VecinoHNApp> createState() => _VecinoHNAppState();
}

class _VecinoHNAppState extends ConsumerState<VecinoHNApp> {
  StreamSubscription<String>? _pushTokenRefreshSubscription;
  StreamSubscription<PushOpenPayload>? _pushOpenSubscription;
  String? _lastPendingSyncKey;
  String? _lastTelemetryKey;
  String? _lastPushOpenKey;
  String? _pendingPushRoute;

  @override
  void initState() {
    super.initState();
    final pushTokenService = ref.read(pushTokenServiceProvider);
    _pushTokenRefreshSubscription = ref
        .read(pushTokenServiceProvider)
        .tokenRefreshes
        .listen(_handleTokenRefresh);
    _pushOpenSubscription = pushTokenService.openedPayloads.listen(_handlePushOpen);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadInitialPushOpen(pushTokenService);
    });
  }

  Future<void> _handleTokenRefresh(String token) async {
    final uid = ref.read(sessionControllerProvider).value?.authUid;
    if (uid == null || uid.isEmpty || token.trim().isEmpty) {
      return;
    }

    await ref.read(profileRepositoryProvider).savePushToken(
          uid: uid,
          token: token,
        );
  }

  @override
  void dispose() {
    _pushTokenRefreshSubscription?.cancel();
    _pushOpenSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);
    final sessionAsync = ref.watch(sessionControllerProvider);

    final session = sessionAsync.valueOrNull;
    final telemetryKey = session == null
        ? null
        : '${session.authUid ?? ''}|${session.coloniaId ?? ''}|${session.stage.name}';
    final syncKey = session?.authUid != null &&
            session!.authUid!.isNotEmpty &&
            session.coloniaId != null &&
            session.coloniaId!.isNotEmpty
        ? '${session.authUid}|${session.coloniaId}'
        : null;

    if (telemetryKey != null && telemetryKey != _lastTelemetryKey) {
      _lastTelemetryKey = telemetryKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _syncTelemetry(session);
      });
    }

    if (syncKey != null && syncKey != _lastPendingSyncKey) {
      _lastPendingSyncKey = syncKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _syncPendingPosts();
      });
    }

    if (session?.stage == SessionStage.ready && _pendingPushRoute != null) {
      final route = _pendingPushRoute!;
      _pendingPushRoute = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(appRouterProvider).go(route);
      });
    }

    return MaterialApp.router(
      title: 'VecinoHN',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      routerConfig: router,
    );
  }

  Future<void> _syncPendingPosts() async {
    try {
      final synced = await ref.read(postRepositoryProvider).syncPendingPosts();
      if (synced > 0) {
        ref.invalidate(feedProvider);
      }
    } catch (_) {
      // Pending post sync is best-effort and must not break app startup.
    }
  }

  Future<void> _syncTelemetry(AppSession? session) async {
    final analytics = ref.read(analyticsServiceProvider);
    final uid = session?.authUid?.trim();
    final coloniaId = session?.coloniaId?.trim();
    final stage = session?.stage.name;

    await analytics.setUserId(uid?.isNotEmpty == true ? uid : null);
    await analytics.setUserProperty('colonia_id', coloniaId?.isNotEmpty == true ? coloniaId : null);
    await analytics.setUserProperty('session_stage', stage);

    try {
      FirebaseCrashlytics.instance.setUserIdentifier(
        uid != null && uid.isNotEmpty ? uid : 'guest',
      );
      FirebaseCrashlytics.instance.setCustomKey('colonia_id', coloniaId ?? '');
      FirebaseCrashlytics.instance.setCustomKey('session_stage', stage ?? 'unknown');
    } catch (_) {
      // Crashlytics is best-effort and may be unavailable in tests or local runs.
    }
  }

  Future<void> _loadInitialPushOpen(PushTokenService pushTokenService) async {
    final payload = await pushTokenService.getInitialOpenPayload();
    if (payload == null) {
      return;
    }

    await _handlePushOpen(payload);
  }

  Future<void> _handlePushOpen(PushOpenPayload payload) async {
    final key = '${payload.type}|${payload.postId ?? ''}';
    if (key == _lastPushOpenKey) {
      return;
    }
    _lastPushOpenKey = key;

    final route = routeForPushOpen(payload);

    await ref.read(analyticsServiceProvider).logEvent(
      AnalyticsEvents.pushOpen,
      parameters: {
        'type': payload.type,
        if ((payload.postId ?? '').isNotEmpty) 'post_id': payload.postId,
        'destination': route,
      },
    );

    ref.invalidate(notificationsProvider);
    final session = ref.read(sessionControllerProvider).valueOrNull;
    if (session?.stage == SessionStage.ready) {
      ref.read(appRouterProvider).go(route);
      return;
    }

    _pendingPushRoute = route;
  }
}
