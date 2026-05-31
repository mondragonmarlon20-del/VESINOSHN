import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/core/analytics/analytics_events.dart';
import 'package:vecino_hn/core/analytics/analytics_service.dart';
import 'package:vecino_hn/features/auth/domain/auth_service.dart';
import 'package:vecino_hn/features/auth/domain/session_repository.dart';

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return InMemorySessionRepository();
});

final sessionControllerProvider =
    AsyncNotifierProvider<SessionController, AppSession>(SessionController.new);

class SessionController extends AsyncNotifier<AppSession> {
  @override
  Future<AppSession> build() {
    return ref.read(sessionRepositoryProvider).restoreSession();
  }

  Future<void> continueToProfile() async {
    await continueAsGuest();
  }

  Future<void> continueAsGuest() async {
    final current = state.value ?? const AppSession();
    final authSession = await ref.read(authServiceProvider).signInAnonymously();
    state = AsyncData(await _hydrateAuthenticatedSession(current, authSession));
    await _persist();
    _logEvent(
      AnalyticsEvents.onboardingStarted,
      parameters: {
        'auth_provider': authSession.provider.name,
        'has_uid': authSession.uid != null,
      },
    );
  }

  Future<void> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    final current = state.value ?? const AppSession();
    final authSession = await ref.read(authServiceProvider).signInWithEmailPassword(
          email: email,
          password: password,
        );

    state = AsyncData(await _hydrateAuthenticatedSession(current, authSession));
    await _persist();
  }

  Future<void> registerWithEmailPassword({
    required String email,
    required String password,
  }) async {
    final current = state.value ?? const AppSession();
    final authSession = await ref.read(authServiceProvider).registerWithEmailPassword(
          email: email,
          password: password,
        );

    state = AsyncData(await _hydrateAuthenticatedSession(current, authSession));
    await _persist();
  }

  Future<void> saveProfile({
    required String nombre,
    required String apellido,
  }) async {
    final current = state.value ?? const AppSession();
    state = AsyncData(
      current.copyWith(
        nombre: nombre.trim(),
        apellido: apellido.trim(),
      ),
    );
    await _persist();
    _logEvent(
      AnalyticsEvents.profileCompleted,
      parameters: {
        'has_nombre': nombre.trim().isNotEmpty,
        'has_apellido': apellido.trim().isNotEmpty,
      },
    );
  }

  Future<void> selectColonia({
    required String coloniaId,
    required String coloniaNombre,
    required String ciudad,
    required String depto,
  }) async {
    final current = state.value ?? const AppSession();
    state = AsyncData(
      current.copyWith(
        coloniaId: coloniaId,
        coloniaNombre: coloniaNombre,
        ciudad: ciudad,
        depto: depto,
      ),
    );
    await _persist();
    _logEvent(
      AnalyticsEvents.coloniaSelected,
      parameters: {
        'colonia_id': coloniaId,
        'ciudad': ciudad,
        'depto': depto,
      },
    );
    _logEvent(AnalyticsEvents.onboardingCompleted);
  }

  Future<void> reset() async {
    state = const AsyncData(AppSession());
    await ref.read(sessionRepositoryProvider).clearSession();
    await ref.read(authServiceProvider).signOut();
    _logEvent(AnalyticsEvents.sessionReset);
  }

  Future<void> _persist() {
    return ref.read(sessionRepositoryProvider).saveSession(
          state.value ?? const AppSession(),
        );
  }

  Future<AppSession> _hydrateAuthenticatedSession(
    AppSession current,
    AuthSessionResult authSession,
  ) async {
    final uid = authSession.uid;
    if (uid == null || uid.isEmpty) {
      return current.copyWith(
        isAuthenticated: authSession.isAuthenticated,
        authUid: uid,
      );
    }

    return ref.read(sessionRepositoryProvider).restoreSessionForUid(uid);
  }

  void _logEvent(String name, {Map<String, Object?> parameters = const {}}) {
    ref.read(analyticsServiceProvider).logEvent(name, parameters: parameters);
  }
}

class AppSession {
  const AppSession({
    this.isAuthenticated = false,
    this.authUid,
    this.nombre,
    this.apellido,
    this.coloniaId,
    this.coloniaNombre,
    this.ciudad,
    this.depto,
  });

  final bool isAuthenticated;
  final String? authUid;
  final String? nombre;
  final String? apellido;
  final String? coloniaId;
  final String? coloniaNombre;
  final String? ciudad;
  final String? depto;

  SessionStage get stage {
    if (!isAuthenticated) {
      return SessionStage.welcome;
    }
    if (!_hasProfile) {
      return SessionStage.profile;
    }
    if (!_hasColonia) {
      return SessionStage.colonia;
    }
    return SessionStage.ready;
  }

  String get displayName {
    final firstName = (nombre ?? '').trim();
    final lastName = (apellido ?? '').trim();

    return '$firstName $lastName'.trim();
  }

  bool get _hasProfile =>
      (nombre?.trim().isNotEmpty ?? false) &&
      (apellido?.trim().isNotEmpty ?? false);

  bool get _hasColonia => coloniaId?.trim().isNotEmpty ?? false;

  AppSession copyWith({
    bool? isAuthenticated,
    String? authUid,
    String? nombre,
    String? apellido,
    String? coloniaId,
    String? coloniaNombre,
    String? ciudad,
    String? depto,
  }) {
    return AppSession(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      authUid: authUid ?? this.authUid,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      coloniaId: coloniaId ?? this.coloniaId,
      coloniaNombre: coloniaNombre ?? this.coloniaNombre,
      ciudad: ciudad ?? this.ciudad,
      depto: depto ?? this.depto,
    );
  }

  Map<String, Object?> toJson() {
    return {
      'isAuthenticated': isAuthenticated,
      'authUid': authUid,
      'nombre': nombre,
      'apellido': apellido,
      'coloniaId': coloniaId,
      'coloniaNombre': coloniaNombre,
      'ciudad': ciudad,
      'depto': depto,
    };
  }

  factory AppSession.fromJson(Map<String, dynamic> json) {
    return AppSession(
      isAuthenticated: json['isAuthenticated'] as bool? ?? false,
      authUid: json['authUid'] as String?,
      nombre: json['nombre'] as String?,
      apellido: json['apellido'] as String?,
      coloniaId: json['coloniaId'] as String?,
      coloniaNombre: json['coloniaNombre'] as String?,
      ciudad: json['ciudad'] as String?,
      depto: json['depto'] as String?,
    );
  }
}

enum SessionStage {
  welcome,
  profile,
  colonia,
  ready,
}

class InMemorySessionRepository implements SessionRepository {
  AppSession _session = const AppSession();

  @override
  Future<void> clearSession() async {
    _session = const AppSession();
  }

  @override
  Future<AppSession> restoreSession() async {
    return _session;
  }

  @override
  Future<AppSession> restoreSessionForUid(String uid) async {
    if (_session.authUid == uid) {
      return _session;
    }

    return AppSession(
      isAuthenticated: true,
      authUid: uid,
      nombre: _session.nombre,
      apellido: _session.apellido,
      coloniaId: _session.coloniaId,
      coloniaNombre: _session.coloniaNombre,
      ciudad: _session.ciudad,
      depto: _session.depto,
    );
  }

  @override
  Future<void> saveSession(AppSession session) async {
    _session = session;
  }
}
