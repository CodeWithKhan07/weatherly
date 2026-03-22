import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/weather/domain/entity/weather_load_result.dart';
import 'package:weatherly/features/weather/domain/repository/weather_repository.dart';

class GetWeatherUseCase {
  const GetWeatherUseCase(this._repository);

  final WeatherRepository _repository;

  Future<WeatherLoadResult> call({
    required LocationEntity location,
    bool forceRefresh = false,
  }) {
    return _repository.getWeather(
      location: location,
      forceRefresh: forceRefresh,
    );
  }
}
