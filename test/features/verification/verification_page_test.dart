import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/domain/session_repository.dart';
import 'package:vecino_hn/features/profile/data/firestore_profile_repository.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';
import 'package:vecino_hn/features/verification/presentation/verification_page.dart';

void main() {
  testWidgets('submits basic verification request and updates profile level', (WidgetTester tester) async {
    final profileRepository = InMemoryProfileRepository({
      'user-1': const UserProfile(
        uid: 'user-1',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        nivelVerificacion: 'telefono',
      ),
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(
            _StaticSessionRepository(
              const AppSession(
                isAuthenticated: true,
                authUid: 'user-1',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                ciudad: 'Trojes',
                depto: 'El Paraiso',
              ),
            ),
          ),
          profileRepositoryProvider.overrideWithValue(profileRepository),
        ],
        child: const MaterialApp(home: VerificationPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Verificado por telefono'), findsNWidgets(2));
    expect(find.text('Solicitar revision basica'), findsOneWidget);

    await tester.ensureVisible(find.text('Solicitar revision basica'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Solicitar revision basica'));
    await tester.pump();
    await tester.pumpAndSettle();

    final updated = await profileRepository.fetchByUid('user-1');
    expect(updated?.nivelVerificacion, 'recibo_pendiente');
    expect(find.text('Solicitud enviada. Tu cuenta quedo en revision basica.'), findsOneWidget);
  });
}

class _StaticSessionRepository implements SessionRepository {
  _StaticSessionRepository(this.session);

  final AppSession session;

  @override
  Future<void> clearSession() async {}

  @override
  Future<AppSession> restoreSession() async {
    return session;
  }

  @override
  Future<AppSession> restoreSessionForUid(String uid) async {
    return session;
  }

  @override
  Future<void> saveSession(AppSession session) async {}
}