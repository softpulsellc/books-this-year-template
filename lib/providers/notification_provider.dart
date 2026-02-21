import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/notification_service.dart';

/// Provider for FCM token
final fcmTokenProvider = FutureProvider<String?>((ref) async {
  return NotificationService.instance.fcmToken;
});

/// Provider for notification enabled status
final notificationsEnabledProvider = FutureProvider<bool>((ref) async {
  return await NotificationService.instance.areNotificationsEnabled();
});

/// Provider for notification actions
final notificationActionsProvider = Provider<NotificationActions>((ref) {
  return NotificationActions();
});

class NotificationActions {
  /// Enable or disable notifications
  Future<void> setEnabled(bool enabled) async {
    await NotificationService.instance.setNotificationsEnabled(enabled);
  }
  
  /// Subscribe to a topic (e.g., 'all_users', 'premium_users')
  Future<void> subscribeToTopic(String topic) async {
    await NotificationService.instance.subscribeToTopic(topic);
  }
  
  /// Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await NotificationService.instance.unsubscribeFromTopic(topic);
  }
}
