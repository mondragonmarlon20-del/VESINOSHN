import 'package:firebase_auth/firebase_auth.dart';
import 'package:vecino_hn/features/auth/domain/auth_service.dart';

class FirebaseAuthService implements AuthService {
  FirebaseAuthService(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  @override
  Future<AuthSessionResult> signInAnonymously() async {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser != null) {
      return _mapUser(currentUser);
    }

    try {
      final credential = await _firebaseAuth.signInAnonymously();
      return _mapUser(credential.user);
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(_mapAuthError(error));
    }
  }

  @override
  Future<AuthSessionResult> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _signOutAnonymousUserIfNeeded();
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return _mapUser(credential.user);
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(_mapAuthError(error));
    }
  }

  @override
  Future<AuthSessionResult> registerWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _signOutAnonymousUserIfNeeded();
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return _mapUser(credential.user);
    } on FirebaseAuthException catch (error) {
      throw AuthFailure(_mapAuthError(error));
    }
  }

  @override
  Future<void> signOut() async {
    if (_firebaseAuth.currentUser != null) {
      await _firebaseAuth.signOut();
    }
  }

  Future<void> _signOutAnonymousUserIfNeeded() async {
    final currentUser = _firebaseAuth.currentUser;
    if (currentUser?.isAnonymous == true) {
      await _firebaseAuth.signOut();
    }
  }

  AuthSessionResult _mapUser(User? user) {
    return AuthSessionResult(
      isAuthenticated: user != null,
      provider: user?.isAnonymous == true
          ? AppAuthProvider.firebaseAnonymous
          : AppAuthProvider.firebaseEmailPassword,
      uid: user?.uid,
    );
  }

  String _mapAuthError(FirebaseAuthException error) {
    switch (error.code) {
      case 'operation-not-allowed':
      case 'configuration-not-found':
      case 'admin-restricted-operation':
        return 'Firebase Authentication no esta configurado. Habilita Email/Password y, si lo necesitas, el proveedor Anonimo en Firebase Console.';
      case 'invalid-email':
        return 'El correo no tiene un formato valido.';
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return 'Correo o contrasena incorrectos.';
      case 'email-already-in-use':
        return 'Ese correo ya esta registrado. Inicia sesion con esa cuenta.';
      case 'weak-password':
        return 'La contrasena es demasiado debil. Usa al menos 6 caracteres.';
      case 'network-request-failed':
        return 'No se pudo conectar con Firebase Authentication. Revisa la conexion a internet del telefono.';
      default:
        return 'No se pudo iniciar sesion con Firebase (${error.code}).';
    }
  }
}
