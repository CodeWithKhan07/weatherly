import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/notifications/notification_service.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/weather/domain/entity/weather_entity.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';

/// Builds and dispatches weather-specific notifications using [NotificationService].
class WeatherNotificationManager {
  WeatherNotificationManager({
    required NotificationService notificationService,
    required AppSettingsController settingsController,
  }) : _notificationService = notificationService,
       _settings = settingsController;

  final NotificationService _notificationService;
  final AppSettingsController _settings;

  /// Show a current weather notification with themed content.
  Future<void> showCurrentWeatherNotification(WeatherEntity weather) async {
    if (!_settings.notificationsEnabled) return;

    final current = weather.current;
    final condition = weatherConditionFor(current.weatherCode, current.isDay);
    final temp = _settings.formatTemperature(current.temperature);
    final feelsLike = _settings.formatTemperature(current.apparentTemperature);
    final wind = _settings.formatWind(current.windSpeed);
    final humidity = '${current.humidity}%';

    final title = '$temp ${condition.label}';
    final body =
        '📍 ${weather.cityName}  •  Feels like $feelsLike\n'
        '💨 $wind  •  💧 $humidity';

    await _notificationService.showWeatherUpdate(
      id: NotificationService.currentWeatherId,
      title: title,
      body: body,
      summary: 'Weather Update',
      payload: {'type': 'current_weather', 'city': weather.cityName},
    );
  }

  /// Show daily forecast summary notification.
  Future<void> showDailyForecastNotification(WeatherEntity weather) async {
    if (!_settings.notificationsEnabled) return;
    if (weather.daily.isEmpty) return;

    final today = weather.daily.first;
    final condition = weatherConditionFor(today.weatherCode, true);
    final high = _settings.formatTemperature(today.maxTemperature);
    final low = _settings.formatTemperature(today.minTemperature);
    final rainChance = today.precipitationProbabilityMax;

    final title = "Today's Forecast — ${condition.label}";
    final body =
        '📍 ${weather.cityName}\n'
        '🌡️ High $high  •  Low $low\n'
        '🌧️ $rainChance% chance of rain';

    await _notificationService.showWeatherUpdate(
      id: NotificationService.dailyForecastId,
      title: title,
      body: body,
      summary: 'Daily Forecast',
      payload: {'type': 'daily_forecast', 'city': weather.cityName},
    );
  }

  /// Check for severe weather conditions and send alert notifications.
  Future<void> checkForWeatherAlerts(WeatherEntity weather) async {
    if (!_settings.notificationsEnabled) return;

    final current = weather.current;
    final alerts = <_WeatherAlert>[];

    // Thunderstorm (WMO codes 95–99)
    if (current.weatherCode >= AppConstants.thunderstormWmoCode) {
      alerts.add(
        _WeatherAlert(
          title: 'Thunderstorm Warning',
          body:
              'Thunderstorm activity detected in ${weather.cityName}. '
              'Stay indoors and avoid open areas.',
        ),
      );
    }

    // Heavy rain (WMO codes 65, 67, 82)
    if (AppConstants.heavyRainWmoCodes.contains(current.weatherCode)) {
      alerts.add(
        _WeatherAlert(
          title: 'Heavy Rain Alert',
          body:
              'Heavy rainfall in ${weather.cityName}. '
              'Expect reduced visibility and possible flooding.',
        ),
      );
    }

    // Heavy snowfall (WMO codes 75, 77, 86)
    if (AppConstants.heavySnowWmoCodes.contains(current.weatherCode)) {
      alerts.add(
        _WeatherAlert(
          title: 'Heavy Snow Alert',
          body:
              'Heavy snowfall in ${weather.cityName}. '
              'Roads may be hazardous.',
        ),
      );
    }

    // Extreme wind (> 60 km/h)
    if (current.windSpeed > AppConstants.windAlertKmh) {
      alerts.add(
        _WeatherAlert(
          title: 'High Wind Warning',
          body:
              'Wind speeds of ${_settings.formatWind(current.windSpeed)} '
              'in ${weather.cityName}. Secure loose objects.',
        ),
      );
    }

    // Very low visibility (< 500m / fog)
    if (current.visibility < AppConstants.visibilityAlertMeters) {
      alerts.add(
        _WeatherAlert(
          title: 'Low Visibility Warning',
          body:
              'Visibility dropped to ${_settings.formatVisibility(current.visibility)} '
              'in ${weather.cityName}. Drive with caution.',
        ),
      );
    }

    for (var i = 0; i < alerts.length; i++) {
      await _notificationService.showWeatherAlert(
        id: NotificationService.weatherAlertBaseId + i,
        title: alerts[i].title,
        body: alerts[i].body,
        payload: {'type': 'weather_alert', 'city': weather.cityName},
      );
    }
  }

  /// Called on each weather update. Always shows the latest weather notification.
  Future<void> onWeatherUpdated(WeatherEntity weather) async {
    if (!_settings.notificationsEnabled) return;

    await checkForWeatherAlerts(weather);
    await showCurrentWeatherNotification(weather);
  }

  /// Cancel all weather notifications.
  Future<void> cancelAll() async {
    await _notificationService.cancelAll();
  }
}

class _WeatherAlert {
  const _WeatherAlert({required this.title, required this.body});
  final String title;
  final String body;
}
