import 'dart:io';

/// Stub notification service for development
/// Replaces flutter_local_notifications and firebase_messaging
/// when building without those packages
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  /// Initialize the notification service
  static Future<void> init() async {
    // Stub - no initialization needed for development
  }

  /// Show a message notification
  Future<void> showMessageNotification({
    required int id,
    required String title,
    required String body,
    required String senderId,
    String? payload,
  }) async {
    print('[Notification] Message: $title - $body');
  }

  /// Show a call notification
  Future<void> showCallNotification({
    required int id,
    required String title,
    required String body,
    required String callerId,
    String? payload,
  }) async {
    print('[Notification] Call: $title - $body');
  }

  /// Show a group notification
  Future<void> showGroupNotification({
    required int id,
    required String title,
    required String body,
    required String groupId,
    String? payload,
  }) async {
    print('[Notification] Group: $title - $body');
  }

  /// Show a system notification
  Future<void> showSystemNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    print('[Notification] System: $title - $body');
  }

  /// Cancel a notification by ID
  Future<void> cancelNotification(int id) async {
    print('[Notification] Cancelled: $id');
  }

  /// Cancel all notifications
  Future<void> cancelAllNotifications() async {
    print('[Notification] Cancelled all');
  }

  /// Request notification permissions
  static Future<bool> requestPermissions() async {
    if (Platform.isAndroid) {
      return true;
    } else if (Platform.isIOS) {
      return true;
    }
    return false;
  }

  /// Check if notifications are enabled
  static Future<bool> areNotificationsEnabled() async {
    return true;
  }

  /// Handle notification tapped
  static Future<void> handleNotificationTapped(String? payload) async {
    if (payload != null) {
      print('[Notification] Tapped with payload: $payload');
    }
  }
}
