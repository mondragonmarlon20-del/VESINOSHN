import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return const DebugAnalyticsService();
});

Map<String, Object> normalizeAnalyticsParameters(
  Map<String, Object?> parameters,
) {
  return {
    for (final entry in parameters.entries)
      if (entry.value != null) entry.key: _normalizeAnalyticsValue(entry.value!),
  };
}

Object _normalizeAnalyticsValue(Object value) {
  if (value is bool) {
    return value ? 1 : 0;
  }

  return value;
}

abstract class AnalyticsService {
  Future<void> setUserId(String? userId);

  Future<void> setUserProperty(String name, String? value);

  Future<void> logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
  });
}

class DebugAnalyticsService implements AnalyticsService {
  const DebugAnalyticsService();

  @override
  Future<void> setUserId(String? userId) async {}

  @override
  Future<void> setUserProperty(String name, String? value) async {}

  @override
  Future<void> logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
  }) async {
    debugPrint('analytics:$name $parameters');
  }
}
