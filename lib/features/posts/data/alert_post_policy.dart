import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';

final alertPostPolicyProvider = Provider<AlertPostPolicy>((ref) {
  return const NoOpAlertPostPolicy();
});

abstract class AlertPostPolicy {
  Future<void> validateBeforeCreate(CreatePostInput input);
  Future<void> recordCreatedPost(CreatePostInput input);
}

class NoOpAlertPostPolicy implements AlertPostPolicy {
  const NoOpAlertPostPolicy();

  @override
  Future<void> recordCreatedPost(CreatePostInput input) async {}

  @override
  Future<void> validateBeforeCreate(CreatePostInput input) async {}
}

class SharedPreferencesAlertPostPolicy implements AlertPostPolicy {
  SharedPreferencesAlertPostPolicy(this._preferences);

  static const _maxAlertsPerHour = 2;
  static const _window = Duration(hours: 1);

  final SharedPreferences _preferences;

  @override
  Future<void> validateBeforeCreate(CreatePostInput input) async {
    if (input.urgente && input.tipo != PostCategory.alerta) {
      throw const PostPolicyException(
        'Solo las publicaciones tipo alerta pueden marcarse como urgentes.',
      );
    }

    if (input.tipo != PostCategory.alerta) {
      return;
    }

    final now = DateTime.now();
    final timestamps = _readTimestamps(_keyFor(input));
    final recent = timestamps.where((item) => now.difference(item) <= _window).toList();
    if (recent.length >= _maxAlertsPerHour) {
      throw const PostPolicyException(
        'Ya alcanzaste el maximo de 2 alertas por hora para tu colonia.',
      );
    }
  }

  @override
  Future<void> recordCreatedPost(CreatePostInput input) async {
    if (input.tipo != PostCategory.alerta) {
      return;
    }

    final key = _keyFor(input);
    final now = DateTime.now();
    final timestamps = _readTimestamps(key)
        .where((item) => now.difference(item) <= _window)
        .toList()
      ..add(now);
    final payload = timestamps.map((item) => item.toIso8601String()).toList();
    await _preferences.setString(key, jsonEncode(payload));
  }

  List<DateTime> _readTimestamps(String key) {
    final raw = _preferences.getString(key);
    if (raw == null || raw.isEmpty) {
      return const [];
    }

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<String>()
          .map(DateTime.tryParse)
          .whereType<DateTime>()
          .toList();
    } catch (_) {
      return const [];
    }
  }

  String _keyFor(CreatePostInput input) {
    return 'alert_post_policy:${input.uid}:${input.coloniaId}';
  }
}

class PostPolicyException implements Exception {
  const PostPolicyException(this.message);

  final String message;

  @override
  String toString() => message;
}