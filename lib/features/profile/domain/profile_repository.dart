import 'package:vecino_hn/features/profile/domain/user_profile.dart';

abstract class ProfileRepository {
  Future<UserProfile?> fetchByUid(String uid);
  Future<List<UserProfile>> fetchPendingVerificationRequests();
  Future<List<UserProfile>> fetchAdminManageableProfiles();
  Future<void> approveVerificationRequest({required String uid});
  Future<void> updateAccountState({required String uid, required String estadoCuenta});
  Future<void> saveProfile(UserProfile profile);
  Future<void> savePushToken({required String uid, required String token});
}