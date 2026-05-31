import 'package:vecino_hn/features/auth/application/session_controller.dart';

abstract class SessionRepository {
  Future<AppSession> restoreSession();
  Future<AppSession> restoreSessionForUid(String uid);
  Future<void> saveSession(AppSession session);
  Future<void> clearSession();
}
