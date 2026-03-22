import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:weatherly/features/location/data/models/location_model.dart';
import 'package:weatherly/features/weather/data/model/current_weather_model.dart';
import 'package:weatherly/features/weather/data/model/daily_weather_model.dart';
import 'package:weatherly/features/weather/data/model/hourly_weather_model.dart';
import 'package:weatherly/features/weather/data/model/weather_model.dart';

class HiveService {
  HiveService._();

  static const String _locationsBox = 'locations_box';
  static const String _weatherBox = 'weather_box';

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters — order must match typeId
    Hive.registerAdapter(LocationModelAdapter()); // typeId: 0
    Hive.registerAdapter(WeatherModelAdapter()); // typeId: 1
    Hive.registerAdapter(CurrentWeatherModelAdapter()); // typeId: 2
    Hive.registerAdapter(HourlyForecastModelAdapter()); // typeId: 3
    Hive.registerAdapter(DailyForecastModelAdapter()); // typeId: 4
    try {
      await Hive.openBox<LocationModel>(_locationsBox);
    } catch (e) {
      debugPrint('HiveService: locations box corrupted, resetting. Error: $e');
      await Hive.deleteBoxFromDisk(_locationsBox);
      await Hive.openBox<LocationModel>(_locationsBox);
    }
    await Hive.openBox<WeatherModel>(_weatherBox);
  }

  static Box<LocationModel> get locationsBox =>
      Hive.box<LocationModel>(_locationsBox);

  static Box<WeatherModel> get weatherBox =>
      Hive.box<WeatherModel>(_weatherBox);
}
