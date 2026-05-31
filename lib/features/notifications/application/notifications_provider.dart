import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/notifications/data/firestore_notification_repository.dart';
import 'package:vecino_hn/features/notifications/domain/app_notification.dart';

final notificationsProvider = FutureProvider<List<AppNotification>>((ref) async {
  final session = await ref.watch(sessionControllerProvider.future);
  final uid = session.authUid;

  if (uid == null || uid.isEmpty) {
    return const [];
  }

  return ref.watch(notificationRepositoryProvider).fetchNotifications(uid: uid);
});

final unreadNotificationsCountProvider = Provider<int>((ref) {
  final notificationsAsync = ref.watch(notificationsProvider);
  return notificationsAsync.valueOrNull?.where((item) => !item.leida).length ?? 0;
});