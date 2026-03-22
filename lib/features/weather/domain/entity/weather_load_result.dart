import 'package:weatherly/features/weather/domain/entity/weather_entity.dart';

enum WeatherLoadSource {
  remote,
  cache,
  cacheFallback,
}

class WeatherLoadResult {
  const WeatherLoadResult({
    required this.weather,
    required this.source,
    this.notice,
  });

  final WeatherEntity weather;
  final WeatherLoadSource source;
  final String? notice;

  bool get isUsingCachedData =>
      source == WeatherLoadSource.cache ||
      source == WeatherLoadSource.cacheFallback;
}
