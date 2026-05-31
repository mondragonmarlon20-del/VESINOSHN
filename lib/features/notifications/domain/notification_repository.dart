import 'package:vecino_hn/features/notifications/domain/app_notification.dart';

abstract class NotificationRepository {
  Future<List<AppNotification>> fetchNotifications({required String uid});

  Future<void> markAsRead({required String notificationId});

  Future<void> markAllAsRead({required String uid});
}