import 'package:weatherly/features/weather/domain/entity/current_weather_entity.dart';
import 'package:weatherly/features/weather/domain/entity/daily_weather_entity.dart';
import 'package:weatherly/features/weather/domain/entity/hourly_weather_entity.dart';

class WeatherEntity {
  const WeatherEntity({
    required this.cityName,
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.current,
    required this.hourly,
    required this.daily,
    required this.fetchedAt,
  });

  final String cityName;
  final double latitude;
  final double longitude;
  final String timezone;
  final CurrentWeatherEntity current;
  final List<HourlyForecastEntity> hourly;
  final List<DailyForecastEntity> daily;
  final DateTime fetchedAt;
}
