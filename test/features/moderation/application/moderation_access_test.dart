import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/moderation/application/moderation_access.dart';
import 'package:vecino_hn/features/profile/application/current_user_profile_provider.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';

void main() {
  test('allows admin users to moderate', () async {
    final container = ProviderContainer(
      overrides: [
        sessionControllerProvider.overrideWith(_FakeSessionController.new),
        currentUserProfileProvider.overrideWith((ref) async {
          return const UserProfile(
            uid: 'admin-1',
            rol: 'admin',
          );
        }),
      ],
    );
    addTearDown(container.dispose);

    final canModerate = await container.read(currentUserCanModerateProvider.future);

    expect(canModerate, isTrue);
  });

  test('blocks vecino users from moderation access', () async {
    final container = ProviderContainer(
      overrides: [
        sessionControllerProvider.overrideWith(_FakeSessionController.new),
        currentUserProfileProvider.overrideWith((ref) async {
          return const UserProfile(
            uid: 'vecino-1',
            rol: 'vecino',
          );
        }),
      ],
    );
    addTearDown(container.dispose);

    final canModerate = await container.read(currentUserCanModerateProvider.future);

    expect(canModerate, isFalse);
  });
}

class _FakeSessionController extends SessionController {
  @override
  Future<AppSession> build() async {
    return const AppSession(
      isAuthenticated: true,
      authUid: 'session-uid',
    );
  }
}