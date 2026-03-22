import 'package:hive/hive.dart';
import 'package:weatherly/features/weather/data/model/current_weather_model.dart';
import 'package:weatherly/features/weather/data/model/daily_weather_model.dart';
import 'package:weatherly/features/weather/data/model/hourly_weather_model.dart';
import 'package:weatherly/features/weather/domain/entity/weather_entity.dart';

part 'weather_model.g.dart';

@HiveType(typeId: 1)
class WeatherModel extends HiveObject {
  WeatherModel({
    required this.cityName,
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.current,
    required this.hourly,
    required this.daily,
    required this.fetchedAt,
  });

  @HiveField(0)
  String cityName;
  @HiveField(1)
  double latitude;
  @HiveField(2)
  double longitude;
  @HiveField(3)
  String timezone;
  @HiveField(4)
  CurrentWeatherModel current;
  @HiveField(5)
  List<HourlyForecastModel> hourly;
  @HiveField(6)
  List<DailyForecastModel> daily;
  @HiveField(7)
  DateTime fetchedAt;

  factory WeatherModel.fromJson(
    Map<String, dynamic> json, {
    required String cityName,
  }) {
    final currentJson = json['current'] as Map<String, dynamic>;
    final hourlyJson = json['hourly'] as Map<String, dynamic>;
    final dailyJson = json['daily'] as Map<String, dynamic>;

    final hourlyCount = (hourlyJson['time'] as List).length;
    final dailyCount = (dailyJson['time'] as List).length;

    return WeatherModel(
      cityName: cityName,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      timezone: json['timezone'] as String,
      current: CurrentWeatherModel.fromJson(currentJson),
      hourly: List.generate(
        hourlyCount,
        (i) => HourlyForecastModel.fromJson(hourlyJson, i),
      ),
      daily: List.generate(
        dailyCount,
        (i) => DailyForecastModel.fromJson(dailyJson, i),
      ),
      fetchedAt: DateTime.now(),
    );
  }

  WeatherEntity toEntity() => WeatherEntity(
    cityName: cityName,
    latitude: latitude,
    longitude: longitude,
    timezone: timezone,
    current: current.toEntity(),
    hourly: hourly.map((h) => h.toEntity()).toList(),
    daily: daily.map((d) => d.toEntity()).toList(),
    fetchedAt: fetchedAt,
  );
}
