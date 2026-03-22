import 'package:get_it/get_it.dart';
import 'package:weatherly/core/routes/app_routes.dart';
import 'package:weatherly/features/location/domain/usecase/get_all_locations_usecase.dart';

/// Determines the initial route after the splash animation completes.
///
/// Keeps the splash widget free of direct data-layer (Hive) access.
class SplashNavigationHelper {
  static String initialRoute() {
    final hasLocations = GetIt.I<GetAllLocationsUseCase>()().isNotEmpty;
    return hasLocations ? RouteNames.home : RouteNames.addLocation;
  }
}
