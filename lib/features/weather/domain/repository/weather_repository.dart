import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/weather/domain/entity/weather_load_result.dart';

abstract class WeatherRepository {
  Future<WeatherLoadResult> getWeather({
    required LocationEntity location,
    bool forceRefresh = false,
  });
}
