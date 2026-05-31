import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:vecino_hn/core/analytics/analytics_service.dart';

class FirebaseAnalyticsService implements AnalyticsService {
  FirebaseAnalyticsService(this._analytics);

  final FirebaseAnalytics _analytics;

  @override
  Future<void> setUserId(String? userId) async {
    try {
      await _analytics.setUserId(id: userId);
    } catch (error, stackTrace) {
      debugPrint('analytics_error:setUserId $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  @override
  Future<void> setUserProperty(String name, String? value) async {
    try {
      await _analytics.setUserProperty(name: name, value: value);
    } catch (error, stackTrace) {
      debugPrint('analytics_error:setUserProperty:$name $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  @override
  Future<void> logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
  }) async {
    try {
      await _analytics.logEvent(
        name: name,
        parameters: normalizeAnalyticsParameters(parameters),
      );
    } catch (error, stackTrace) {
      debugPrint('analytics_error:$name $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
