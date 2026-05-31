import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/profile/application/current_user_profile_provider.dart';

final currentUserIsAdminProvider = FutureProvider<bool>((ref) async {
  final profile = await ref.watch(currentUserProfileProvider.future);
  return (profile?.rol ?? 'vecino') == 'admin';
});