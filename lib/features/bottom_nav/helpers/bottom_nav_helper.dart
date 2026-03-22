import 'package:get_it/get_it.dart';
import 'package:weatherly/common/widgets/weatherly_animated_background.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/domain/usecase/get_all_locations_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/set_active_location_usecase.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_condition.dart';

/// Encapsulates business logic that the bottom-navigation UI must invoke
/// (location switching, weather-scene mapping, etc.) so that the widget tree
/// stays free of direct use-case or service calls.
class BottomNavHelper {
  BottomNavHelper()
    : _getAllLocations = GetIt.I<GetAllLocationsUseCase>(),
      _setActiveLocation = GetIt.I<SetActiveLocationUseCase>();

  final GetAllLocationsUseCase _getAllLocations;
  final SetActiveLocationUseCase _setActiveLocation;

  /// Returns the full list of persisted locations.
  List<LocationEntity> loadLocations() => _getAllLocations();

  /// Marks [location] as the active city.
  Future<void> switchActiveLocation(LocationEntity location) async {
    await _setActiveLocation(location);
  }

  /// Maps a weather tab index + weather code to the appropriate background
  /// animation scene.
  WeatherlyBackgroundScene sceneForTab({
    required int tabIndex,
    required int? weatherCode,
  }) {
    if (tabIndex == 3) return WeatherlyBackgroundScene.ambient;
    if (weatherCode != null) return weatherSceneFor(weatherCode);
    return WeatherlyBackgroundScene.ambient;
  }
}
