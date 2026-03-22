import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

/// Wraps [AwesomeNotifications] with Weatherly-themed notification channels.
class NotificationService {
  NotificationService();

  // Channel keys
  static const String weatherUpdateChannel = 'weather_updates';
  static const String weatherAlertChannel = 'weather_alerts';

  // Notification IDs
  static const int currentWeatherId = 1;
  static const int dailyForecastId = 2;
  static const int weatherAlertBaseId = 100;

  /// Initialize awesome_notifications with Weatherly-themed channels.
  Future<void> init() async {
    await AwesomeNotifications().initialize(
      'resource://mipmap/ic_launcher',
      [
        NotificationChannel(
          channelKey: weatherUpdateChannel,
          channelName: 'Weather Updates',
          channelDescription: 'Current weather and forecast notifications',
          channelGroupKey: 'weather_group',
          defaultColor: const Color(0xFF005EB1),
          ledColor: const Color(0xFF8FC2FF),
          importance: NotificationImportance.Default,
          channelShowBadge: true,
          playSound: false,
          enableVibration: false,
        ),
        NotificationChannel(
          channelKey: weatherAlertChannel,
          channelName: 'Weather Alerts',
          channelDescription: 'Severe weather alerts and warnings',
          channelGroupKey: 'weather_group',
          defaultColor: const Color(0xFFBA1A1A),
          ledColor: const Color(0xFFFFB4AB),
          importance: NotificationImportance.High,
          channelShowBadge: true,
          playSound: true,
          enableVibration: true,
        ),
      ],
      channelGroups: [
        NotificationChannelGroup(
          channelGroupKey: 'weather_group',
          channelGroupName: 'Weather',
        ),
      ],
    );
  }

  /// Request notification permission from the user.
  Future<bool> requestPermission() async {
    final isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      return await AwesomeNotifications()
          .requestPermissionToSendNotifications();
    }
    return true;
  }

  /// Check if notifications are allowed.
  Future<bool> isAllowed() async {
    return await AwesomeNotifications().isNotificationAllowed();
  }

  /// Show a weather update notification.
  Future<void> showWeatherUpdate({
    required int id,
    required String title,
    required String body,
    String? summary,
    String? largeIcon,
    Map<String, String>? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: id,
        channelKey: weatherUpdateChannel,
        title: title,
        body: body,
        summary: summary,
        notificationLayout: NotificationLayout.Messaging,
        largeIcon: largeIcon,
        category: NotificationCategory.Status,
        color: const Color(0xFF005EB1),
        backgroundColor: const Color(0xFFF7F9FC),
        payload: payload,
        autoDismissible: true,
        showWhen: true,
        wakeUpScreen: false,
      ),
    );
  }

  /// Show a weather alert notification (severe conditions).
  Future<void> showWeatherAlert({
    required int id,
    required String title,
    required String body,
    Map<String, String>? payload,
  }) async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: id,
        channelKey: weatherAlertChannel,
        title: '<b>⚠️ $title</b>',
        body: body,
        notificationLayout: NotificationLayout.BigText,
        category: NotificationCategory.Alarm,
        color: const Color(0xFFBA1A1A),
        backgroundColor: const Color(0xFFFFF4E5),
        payload: payload,
        autoDismissible: false,
        showWhen: true,
        wakeUpScreen: true,
      ),
    );
  }

  /// Cancel a specific notification.
  Future<void> cancel(int id) async {
    await AwesomeNotifications().cancel(id);
  }

  /// Cancel all notifications.
  Future<void> cancelAll() async {
    await AwesomeNotifications().cancelAll();
  }
}
