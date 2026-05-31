import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/profile/data/firestore_profile_repository.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';

final currentUserProfileProvider = FutureProvider<UserProfile?>((ref) async {
  final session = await ref.watch(sessionControllerProvider.future);
  final uid = session.authUid;

  if (uid == null || uid.isEmpty) {
    return null;
  }

  return ref.watch(profileRepositoryProvider).fetchByUid(uid);
});