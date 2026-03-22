import 'package:go_router/go_router.dart';
import 'package:weatherly/features/bottom_nav/bottom_nav.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/presentation/ui/add_location_screen.dart';
import 'package:weatherly/features/location/presentation/ui/saved_location_screen.dart';
import 'package:weatherly/features/splash/splash_screen.dart';

class RouteNames {
  RouteNames._();

  static const String splash = '/';
  static const String home = '/home';
  static const String addLocation = '/add-location';
  static const String savedLocations = '/saved-locations';
}

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.home,
        builder: (context, state) => const BottomNavScreen(),
      ),
      GoRoute(
        path: RouteNames.addLocation,
        builder: (context, state) =>
            AddLocationScreen(existingLocation: state.extra as LocationEntity?),
      ),
      GoRoute(
        path: RouteNames.savedLocations,
        builder: (context, state) => const SavedLocationsScreen(),
      ),
    ],
  );
}
