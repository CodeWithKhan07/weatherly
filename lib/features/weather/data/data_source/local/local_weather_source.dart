import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/storage/hive_service.dart';
import 'package:weatherly/features/weather/data/model/weather_model.dart';

class LocalWeatherSource {
  const LocalWeatherSource();

  WeatherModel? getWeather(String locationId) {
    return HiveService.weatherBox.get(locationId);
  }

  Future<void> saveWeather(String locationId, WeatherModel weather) {
    return HiveService.weatherBox.put(locationId, weather);
  }

  bool isCacheFresh(String locationId) {
    final cached = getWeather(locationId);
    if (cached == null) {
      return false;
    }

    return DateTime.now().difference(cached.fetchedAt) <
        AppConstants.weatherCacheDuration;
  }
}
