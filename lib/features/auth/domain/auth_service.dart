import 'package:flutter_riverpod/flutter_riverpod.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return const LocalAuthService();
});

abstract class AuthService {
  Future<AuthSessionResult> signInAnonymously();
  Future<AuthSessionResult> signInWithEmailPassword({
    required String email,
    required String password,
  });
  Future<AuthSessionResult> registerWithEmailPassword({
    required String email,
    required String password,
  });
  Future<void> signOut();
}

class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

class LocalAuthService implements AuthService {
  const LocalAuthService();

  @override
  Future<AuthSessionResult> signInAnonymously() async {
    return const AuthSessionResult(
      isAuthenticated: true,
      provider: AppAuthProvider.local,
    );
  }

  @override
  Future<AuthSessionResult> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return const AuthSessionResult(
      isAuthenticated: true,
      provider: AppAuthProvider.local,
      uid: 'local-user',
    );
  }

  @override
  Future<AuthSessionResult> registerWithEmailPassword({
    required String email,
    required String password,
  }) async {
    return const AuthSessionResult(
      isAuthenticated: true,
      provider: AppAuthProvider.local,
      uid: 'local-user',
    );
  }

  @override
  Future<void> signOut() async {}
}

class AuthSessionResult {
  const AuthSessionResult({
    required this.isAuthenticated,
    required this.provider,
    this.uid,
  });

  final bool isAuthenticated;
  final AppAuthProvider provider;
  final String? uid;
}

enum AppAuthProvider {
  local,
  firebaseAnonymous,
  firebaseEmailPassword,
}
