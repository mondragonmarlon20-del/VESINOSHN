import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/domain/session_repository.dart';

class SharedPreferencesSessionRepository implements SessionRepository {
  SharedPreferencesSessionRepository(this._preferences);

  static const _sessionKey = 'app_session';

  final SharedPreferences _preferences;

  @override
  Future<AppSession> restoreSession() async {
    final raw = _preferences.getString(_sessionKey);
    if (raw == null || raw.isEmpty) {
      return const AppSession();
    }

    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return AppSession.fromJson(decoded);
    } catch (_) {
      return const AppSession();
    }
  }

  @override
  Future<AppSession> restoreSessionForUid(String uid) async {
    final session = await restoreSession();
    return session.copyWith(
      isAuthenticated: true,
      authUid: uid,
    );
  }

  @override
  Future<void> saveSession(AppSession session) {
    return _preferences.setString(_sessionKey, jsonEncode(session.toJson()));
  }

  @override
  Future<void> clearSession() {
    return _preferences.remove(_sessionKey);
  }
}
