import 'package:weatherly/common/widgets/weatherly_animated_background.dart';

class WeatherConditionPresentation {
  const WeatherConditionPresentation({
    required this.label,
    required this.assetName,
  });

  final String label;
  final String assetName;
}

enum WeatherIconMotion { float, sway, haze, drizzle, rain, snow, storm }

/// Internal grouping of WMO weather codes — single source of truth.
enum _WmoGroup {
  clear,
  partlyCloudy,
  overcast,
  fog,
  drizzle,
  moderateRain,
  heavyRain,
  lightSnow,
  heavySnow,
  thunderstorm,
  stormHail,
  unknown,
}

_WmoGroup _groupFor(int code) => switch (code) {
  0 => _WmoGroup.clear,
  1 || 2 => _WmoGroup.partlyCloudy,
  3 => _WmoGroup.overcast,
  45 || 48 => _WmoGroup.fog,
  51 || 53 || 55 || 56 || 57 => _WmoGroup.drizzle,
  61 || 63 || 66 || 80 || 81 => _WmoGroup.moderateRain,
  65 || 67 || 82 => _WmoGroup.heavyRain,
  71 || 73 || 77 || 85 => _WmoGroup.lightSnow,
  75 || 86 => _WmoGroup.heavySnow,
  95 => _WmoGroup.thunderstorm,
  96 || 99 => _WmoGroup.stormHail,
  _ => _WmoGroup.unknown,
};

WeatherConditionPresentation weatherConditionFor(int code, bool isDay) {
  return switch (_groupFor(code)) {
    _WmoGroup.clear => WeatherConditionPresentation(
      label: isDay ? 'Clear sky' : 'Clear night',
      assetName: isDay ? 'clear_day.svg' : 'clear_night.svg',
    ),
    _WmoGroup.partlyCloudy => WeatherConditionPresentation(
      label: 'Partly cloudy',
      assetName: isDay ? 'partly_cloudy_day.svg' : 'partly_cloudy_night.svg',
    ),
    _WmoGroup.overcast => const WeatherConditionPresentation(
      label: 'Overcast',
      assetName: 'overcast.svg',
    ),
    _WmoGroup.fog => const WeatherConditionPresentation(
      label: 'Foggy',
      assetName: 'fog.svg',
    ),
    _WmoGroup.drizzle => const WeatherConditionPresentation(
      label: 'Drizzle',
      assetName: 'drizzle.svg',
    ),
    _WmoGroup.moderateRain => const WeatherConditionPresentation(
      label: 'Rain showers',
      assetName: 'rain_moderate.svg',
    ),
    _WmoGroup.heavyRain => const WeatherConditionPresentation(
      label: 'Heavy rain',
      assetName: 'rain_heavy.svg',
    ),
    _WmoGroup.lightSnow => const WeatherConditionPresentation(
      label: 'Snow',
      assetName: 'snow_light.svg',
    ),
    _WmoGroup.heavySnow => const WeatherConditionPresentation(
      label: 'Heavy snow',
      assetName: 'snow_heavy.svg',
    ),
    _WmoGroup.thunderstorm => const WeatherConditionPresentation(
      label: 'Thunderstorm',
      assetName: 'thunderstorm.svg',
    ),
    _WmoGroup.stormHail => const WeatherConditionPresentation(
      label: 'Storm with hail',
      assetName: 'thunderstorm_hail.svg',
    ),
    _WmoGroup.unknown => const WeatherConditionPresentation(
      label: 'Weather unavailable',
      assetName: 'not_available.svg',
    ),
  };
}

WeatherlyBackgroundScene weatherSceneFor(int code) {
  return switch (_groupFor(code)) {
    _WmoGroup.clear => WeatherlyBackgroundScene.clear,
    _WmoGroup.partlyCloudy ||
    _WmoGroup.overcast => WeatherlyBackgroundScene.cloudy,
    _WmoGroup.fog => WeatherlyBackgroundScene.fog,
    _WmoGroup.drizzle => WeatherlyBackgroundScene.drizzle,
    _WmoGroup.moderateRain ||
    _WmoGroup.heavyRain => WeatherlyBackgroundScene.rain,
    _WmoGroup.lightSnow || _WmoGroup.heavySnow => WeatherlyBackgroundScene.snow,
    _WmoGroup.thunderstorm ||
    _WmoGroup.stormHail => WeatherlyBackgroundScene.storm,
    _WmoGroup.unknown => WeatherlyBackgroundScene.ambient,
  };
}

WeatherIconMotion weatherIconMotionFor(int code) {
  return switch (_groupFor(code)) {
    _WmoGroup.clear => WeatherIconMotion.float,
    _WmoGroup.partlyCloudy || _WmoGroup.overcast => WeatherIconMotion.sway,
    _WmoGroup.fog => WeatherIconMotion.haze,
    _WmoGroup.drizzle => WeatherIconMotion.drizzle,
    _WmoGroup.moderateRain || _WmoGroup.heavyRain => WeatherIconMotion.rain,
    _WmoGroup.lightSnow || _WmoGroup.heavySnow => WeatherIconMotion.snow,
    _WmoGroup.thunderstorm || _WmoGroup.stormHail => WeatherIconMotion.storm,
    _WmoGroup.unknown => WeatherIconMotion.float,
  };
}
