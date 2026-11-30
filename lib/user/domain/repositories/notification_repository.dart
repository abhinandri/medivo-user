import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  // Get notification history
  Stream<List<NotificationEntity>> getNotifications();

  // Mark one notification as read
  Future<void> markAsRead(String notificationId);

  // Mark all notifications as read
  Future<void> markAllAsRead();
}