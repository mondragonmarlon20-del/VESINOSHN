import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/profile/application/current_user_profile_provider.dart';

final currentUserCanModerateProvider = FutureProvider<bool>((ref) async {
  await ref.watch(sessionControllerProvider.future);

  final profile = await ref.watch(currentUserProfileProvider.future);
  final role = profile?.rol ?? 'vecino';
  return role == 'admin' || role == 'moderador';
});