import 'package:hive/hive.dart';
import 'package:weatherly/features/weather/domain/entity/current_weather_entity.dart';

part 'current_weather_model.g.dart';

@HiveType(typeId: 2)
class CurrentWeatherModel extends HiveObject {
  CurrentWeatherModel({
    required this.temperature,
    required this.apparentTemperature,
    required this.humidity,
    required this.weatherCode,
    required this.windSpeed,
    required this.windDirection,
    required this.cloudCover,
    required this.visibility,
    required this.pressure,
    required this.precipitation,
    required this.isDay,
  });

  @HiveField(0)
  double temperature;
  @HiveField(1)
  double apparentTemperature;
  @HiveField(2)
  int humidity;
  @HiveField(3)
  int weatherCode;
  @HiveField(4)
  double windSpeed;
  @HiveField(5)
  int windDirection;
  @HiveField(6)
  int cloudCover;
  @HiveField(7)
  double visibility;
  @HiveField(8)
  double pressure;
  @HiveField(9)
  double precipitation;
  @HiveField(10)
  bool isDay;

  factory CurrentWeatherModel.fromJson(Map<String, dynamic> json) {
    return CurrentWeatherModel(
      temperature: (json['temperature_2m'] as num).toDouble(),
      apparentTemperature: (json['apparent_temperature'] as num).toDouble(),
      humidity: (json['relative_humidity_2m'] as num).toInt(),
      weatherCode: (json['weather_code'] as num).toInt(),
      windSpeed: (json['wind_speed_10m'] as num).toDouble(),
      windDirection: (json['wind_direction_10m'] as num).toInt(),
      cloudCover: (json['cloud_cover'] as num).toInt(),
      visibility: (json['visibility'] as num).toDouble(),
      pressure: (json['surface_pressure'] as num).toDouble(),
      precipitation: (json['precipitation'] as num).toDouble(),
      isDay: (json['is_day'] as num).toInt() == 1,
    );
  }

  CurrentWeatherEntity toEntity() => CurrentWeatherEntity(
    temperature: temperature,
    apparentTemperature: apparentTemperature,
    humidity: humidity,
    weatherCode: weatherCode,
    windSpeed: windSpeed,
    windDirection: windDirection,
    cloudCover: cloudCover,
    visibility: visibility,
    pressure: pressure,
    precipitation: precipitation,
    isDay: isDay,
  );
}
