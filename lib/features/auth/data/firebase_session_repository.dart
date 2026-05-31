import 'package:firebase_auth/firebase_auth.dart';
import 'package:vecino_hn/core/push/push_token_service.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/domain/session_repository.dart';
import 'package:vecino_hn/features/profile/domain/profile_repository.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';

class FirebaseSessionRepository implements SessionRepository {
  FirebaseSessionRepository(
    this._profileRepository,
    this._firebaseAuth,
    this._pushTokenService,
  );

  final ProfileRepository _profileRepository;
  final FirebaseAuth _firebaseAuth;
  final PushTokenService _pushTokenService;

  @override
  Future<void> clearSession() async {}

  @override
  Future<AppSession> restoreSession() async {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser == null) {
      return const AppSession();
    }

    if (currentUser.isAnonymous) {
      final profile = await _profileRepository.fetchByUid(currentUser.uid);
      if (profile == null) {
        await _firebaseAuth.signOut();
        return const AppSession();
      }
    }

    return restoreSessionForUid(currentUser.uid);
  }

  @override
  Future<void> saveSession(AppSession session) async {
    final uid = session.authUid;
    if (uid == null || uid.isEmpty) {
      return;
    }

    if (!_hasProfileDraft(session)) {
      return;
    }

    await _profileRepository.saveProfile(
      UserProfile(
        uid: uid,
        nombre: session.nombre,
        apellido: session.apellido,
        coloniaId: session.coloniaId,
        coloniaNombre: session.coloniaNombre,
        ciudad: session.ciudad,
        depto: session.depto,
      ),
    );

    await _syncPushToken(uid);
  }

  bool _hasProfileDraft(AppSession session) {
    return [
      session.nombre,
      session.apellido,
      session.coloniaId,
      session.coloniaNombre,
      session.ciudad,
      session.depto,
    ].any((value) => value != null && value.trim().isNotEmpty);
  }

  @override
  Future<AppSession> restoreSessionForUid(String uid) async {
    final profile = await _profileRepository.fetchByUid(uid);

    if (profile == null) {
      return AppSession(
        isAuthenticated: true,
        authUid: uid,
      );
    }

    await _syncPushToken(uid);

    return AppSession(
      isAuthenticated: true,
      authUid: uid,
      nombre: profile.nombre,
      apellido: profile.apellido,
      coloniaId: profile.coloniaId,
      coloniaNombre: profile.coloniaNombre,
      ciudad: profile.ciudad,
      depto: profile.depto,
    );
  }

  Future<void> _syncPushToken(String uid) async {
    final token = await _pushTokenService.getToken();
    if (token == null || token.trim().isEmpty) {
      return;
    }

    try {
      await _profileRepository.savePushToken(uid: uid, token: token);
    } catch (_) {
      // Push token sync is best-effort and must not block session restore.
    }
  }
}
