import 'package:get_it/get_it.dart';
import 'package:weatherly/core/notifications/notification_service.dart';
import 'package:weatherly/core/notifications/weather_notification_manager.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';

/// Handles the side-effects of toggling notifications on / off so that
/// UI widgets don't directly call notification services.
class NotificationToggleHelper {
  /// Attempts to enable or disable notifications.
  ///
  /// Returns `true` when the state was successfully changed, or `false` if the
  /// user denied the permission prompt.
  static Future<bool> toggle({
    required bool enable,
    required AppSettingsController settings,
  }) async {
    if (enable) {
      final granted = await GetIt.I<NotificationService>().requestPermission();
      if (!granted) return false;
    } else {
      GetIt.I<WeatherNotificationManager>().cancelAll();
    }
    await settings.setNotificationsEnabled(enable);
    return true;
  }
}
