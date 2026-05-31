import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/core/push/push_open_payload.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/data/firebase_session_repository.dart';
import 'package:vecino_hn/features/profile/domain/profile_repository.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';
import 'package:vecino_hn/core/push/push_token_service.dart';

void main() {
  test('saveSession persists profile and push token', () async {
    final profileRepository = _FakeProfileRepository();
    final repository = FirebaseSessionRepository(
      profileRepository,
      _FakeFirebaseAuth(),
      const _FakePushTokenService('token-123'),
    );

    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-1',
        nombre: 'Marlon',
        apellido: 'Sauceda',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    expect(profileRepository.savedProfiles, hasLength(1));
    expect(profileRepository.savedProfiles.single.uid, 'uid-1');
    expect(profileRepository.savedPushTokens, ['uid-1:token-123']);
  });

  test('restoreSessionForUid syncs push token for existing profile', () async {
    final profileRepository = _FakeProfileRepository(
      existingProfile: const UserProfile(
        uid: 'uid-2',
        nombre: 'Ana',
        apellido: 'Lopez',
        coloniaId: 'bo_san_rafael',
        coloniaNombre: 'Bo. San Rafael',
        ciudad: 'Danli',
        depto: 'El Paraiso',
      ),
    );
    final repository = FirebaseSessionRepository(
      profileRepository,
      _FakeFirebaseAuth(),
      const _FakePushTokenService('token-456'),
    );

    final session = await repository.restoreSessionForUid('uid-2');

    expect(session.authUid, 'uid-2');
    expect(session.nombre, 'Ana');
    expect(profileRepository.savedPushTokens, ['uid-2:token-456']);
  });

  test('saveSession skips profile write when login has no profile data yet', () async {
    final profileRepository = _FakeProfileRepository();
    final repository = FirebaseSessionRepository(
      profileRepository,
      _FakeFirebaseAuth(),
      const _FakePushTokenService('token-789'),
    );

    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-3',
      ),
    );

    expect(profileRepository.savedProfiles, isEmpty);
    expect(profileRepository.savedPushTokens, isEmpty);
  });

  test('restoreSession clears anonymous auth without saved profile', () async {
    final profileRepository = _FakeProfileRepository();
    final firebaseAuth = _TrackingFirebaseAuth(
      user: _FakeUser(uid: 'anon-1', isAnonymous: true),
    );

    final repository = FirebaseSessionRepository(
      profileRepository,
      firebaseAuth,
      const _FakePushTokenService('token-000'),
    );

    final session = await repository.restoreSession();

    expect(session.isAuthenticated, isFalse);
    expect(firebaseAuth.signOutCalls, 1);
  });
}

class _FakeFirebaseAuth extends Fake implements FirebaseAuth {}

class _FakeUser extends Fake implements User {
  _FakeUser({this.uid = 'uid', this.isAnonymous = false});

  @override
  final String uid;

  @override
  final bool isAnonymous;
}

class _TrackingFirebaseAuth extends Fake implements FirebaseAuth {
  _TrackingFirebaseAuth({this.user});

  User? user;
  int signOutCalls = 0;

  @override
  User? get currentUser => user;

  @override
  Future<void> signOut() async {
    signOutCalls += 1;
    user = null;
  }
}

class _FakeProfileRepository implements ProfileRepository {
  _FakeProfileRepository({this.existingProfile});

  final UserProfile? existingProfile;
  final List<UserProfile> savedProfiles = <UserProfile>[];
  final List<String> savedPushTokens = <String>[];

  @override
  Future<UserProfile?> fetchByUid(String uid) async {
    return existingProfile;
  }

  @override
  Future<List<UserProfile>> fetchPendingVerificationRequests() async {
    return const <UserProfile>[];
  }

  @override
  Future<List<UserProfile>> fetchAdminManageableProfiles() async {
    return const <UserProfile>[];
  }

  @override
  Future<void> approveVerificationRequest({required String uid}) async {}

  @override
  Future<void> updateAccountState({required String uid, required String estadoCuenta}) async {}

  @override
  Future<void> saveProfile(UserProfile profile) async {
    savedProfiles.add(profile);
  }

  @override
  Future<void> savePushToken({required String uid, required String token}) async {
    savedPushTokens.add('$uid:$token');
  }
}

class _FakePushTokenService implements PushTokenService {
  const _FakePushTokenService(this.token);

  final String? token;

  @override
  Future<String?> getToken() async {
    return token;
  }

  @override
  Future<PushOpenPayload?> getInitialOpenPayload() async {
    return null;
  }

  @override
  Stream<String> get tokenRefreshes => const Stream<String>.empty();

  @override
  Stream<PushOpenPayload> get openedPayloads => const Stream<PushOpenPayload>.empty();
}