import 'package:awesome_notifications/awesome_notifications.dart';

/// Static callback handlers for awesome_notifications background events.
///
/// These must be top-level or static functions annotated with `@pragma('vm:entry-point')`
/// so the Dart VM can find them when the app is terminated.
class NotificationController {
  /// Called when a notification is created.
  @pragma('vm:entry-point')
  static Future<void> onNotificationCreatedMethod(
    ReceivedNotification receivedNotification,
  ) async {
    // No-op: logging only if needed.
  }

  /// Called when a notification is displayed.
  @pragma('vm:entry-point')
  static Future<void> onNotificationDisplayedMethod(
    ReceivedNotification receivedNotification,
  ) async {
    // No-op: can track display metrics here.
  }

  /// Called when a notification action is received (user taps).
  @pragma('vm:entry-point')
  static Future<void> onActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    // Handle notification taps — navigate to appropriate screen.
    final payload = receivedAction.payload;
    if (payload == null) return;

    final type = payload['type'];
    switch (type) {
      case 'current_weather':
      case 'daily_forecast':
      case 'weather_alert':
        // The app will navigate to the weather tab when opened.
        // GoRouter handles the deep link via the initial route.
        break;
    }
  }

  /// Called when a notification is dismissed.
  @pragma('vm:entry-point')
  static Future<void> onDismissActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    // No-op
  }

  /// Set up all listeners. Call this once in the app lifecycle.
  static void initializeListeners() {
    AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
      onNotificationCreatedMethod: onNotificationCreatedMethod,
      onNotificationDisplayedMethod: onNotificationDisplayedMethod,
      onDismissActionReceivedMethod: onDismissActionReceivedMethod,
    );
  }
}
