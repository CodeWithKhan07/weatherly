import 'package:hive/hive.dart';
import 'package:weatherly/features/weather/domain/entity/hourly_weather_entity.dart';

part 'hourly_weather_model.g.dart';

@HiveType(typeId: 3)
class HourlyForecastModel extends HiveObject {
  HourlyForecastModel({
    required this.time,
    required this.temperature,
    required this.weatherCode,
    required this.precipitationProbability,
    required this.windSpeed,
    required this.isDay,
  });

  @HiveField(0)
  DateTime time;
  @HiveField(1)
  double temperature;
  @HiveField(2)
  int weatherCode;
  @HiveField(3)
  int precipitationProbability;
  @HiveField(4)
  double windSpeed;
  @HiveField(5)
  bool isDay;

  factory HourlyForecastModel.fromJson(Map<String, dynamic> json, int index) {
    return HourlyForecastModel(
      time: DateTime.parse(json['time'][index] as String),
      temperature: (json['temperature_2m'][index] as num).toDouble(),
      weatherCode: (json['weather_code'][index] as num).toInt(),
      precipitationProbability:
          (json['precipitation_probability'][index] as num).toInt(),
      windSpeed: (json['wind_speed_10m'][index] as num).toDouble(),
      isDay: (json['is_day'][index] as num).toInt() == 1,
    );
  }

  HourlyForecastEntity toEntity() => HourlyForecastEntity(
    time: time,
    temperature: temperature,
    weatherCode: weatherCode,
    precipitationProbability: precipitationProbability,
    windSpeed: windSpeed,
    isDay: isDay,
  );
}
