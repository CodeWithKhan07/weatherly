import 'package:hive/hive.dart';
import 'package:weatherly/features/weather/domain/entity/daily_weather_entity.dart';

part 'daily_weather_model.g.dart';

@HiveType(typeId: 4)
class DailyForecastModel extends HiveObject {
  DailyForecastModel({
    required this.date,
    required this.weatherCode,
    required this.maxTemperature,
    required this.minTemperature,
    required this.sunrise,
    required this.sunset,
    required this.uvIndexMax,
    required this.precipitationProbabilityMax,
    required this.precipitationSum,
    required this.maxWindSpeed,
  });

  @HiveField(0)
  DateTime date;
  @HiveField(1)
  int weatherCode;
  @HiveField(2)
  double maxTemperature;
  @HiveField(3)
  double minTemperature;
  @HiveField(4)
  DateTime sunrise;
  @HiveField(5)
  DateTime sunset;
  @HiveField(6)
  double uvIndexMax;
  @HiveField(7)
  int precipitationProbabilityMax;
  @HiveField(8)
  double precipitationSum;
  @HiveField(9)
  double maxWindSpeed;

  factory DailyForecastModel.fromJson(Map<String, dynamic> json, int index) {
    return DailyForecastModel(
      date: DateTime.parse(json['time'][index] as String),
      weatherCode: (json['weather_code'][index] as num).toInt(),
      maxTemperature: (json['temperature_2m_max'][index] as num).toDouble(),
      minTemperature: (json['temperature_2m_min'][index] as num).toDouble(),
      sunrise: DateTime.parse(json['sunrise'][index] as String),
      sunset: DateTime.parse(json['sunset'][index] as String),
      uvIndexMax: (json['uv_index_max'][index] as num).toDouble(),
      precipitationProbabilityMax:
          (json['precipitation_probability_max'][index] as num).toInt(),
      precipitationSum: (json['precipitation_sum'][index] as num).toDouble(),
      maxWindSpeed: (json['wind_speed_10m_max'][index] as num).toDouble(),
    );
  }

  DailyForecastEntity toEntity() => DailyForecastEntity(
    date: date,
    weatherCode: weatherCode,
    maxTemperature: maxTemperature,
    minTemperature: minTemperature,
    sunrise: sunrise,
    sunset: sunset,
    uvIndexMax: uvIndexMax,
    precipitationProbabilityMax: precipitationProbabilityMax,
    precipitationSum: precipitationSum,
    maxWindSpeed: maxWindSpeed,
  );
}
