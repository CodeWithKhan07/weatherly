import 'package:get_it/get_it.dart';
import 'package:weatherly/core/notifications/notification_service.dart';
import 'package:weatherly/core/notifications/weather_notification_manager.dart';
import 'package:weatherly/core/storage/storage_service.dart';
import 'package:weatherly/features/location/data/data_source/local/local_location_source.dart';
import 'package:weatherly/features/location/data/data_source/remote/remote_location_source.dart';
import 'package:weatherly/features/location/data/repository/location_repository_impl.dart';
import 'package:weatherly/features/location/domain/repository/location_repository.dart';
import 'package:weatherly/features/location/domain/usecase/clear_all_locations_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/delete_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/get_active_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/get_all_locations_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/get_current_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/location_exists_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/save_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/search_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/set_active_location_usecase.dart';
import 'package:weatherly/features/location/domain/usecase/update_location_usecase.dart';
import 'package:weatherly/features/location/presentation/bloc/location_bloc.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/weather/data/data_source/local/local_weather_source.dart';
import 'package:weatherly/features/weather/data/data_source/remote/remote_weather_source.dart';
import 'package:weatherly/features/weather/data/repository/weather_repository_impl.dart';
import 'package:weatherly/features/weather/domain/repository/weather_repository.dart';
import 'package:weatherly/features/weather/domain/usecase/get_weather_usecase.dart';
import 'package:weatherly/features/weather/presentation/bloc/weather_bloc.dart';

final sl = GetIt.instance;

class DependencyInjection {
  static Future<void> init() async {
    await _registerCore();
    _registerDataSources();
    _registerRepositories();
    _registerUseCases();
    _registerNotifications();
    _registerBlocs();
  }

  static Future<void> _registerCore() async {
    final storageService = await StorageService.init();
    sl.registerLazySingleton<StorageService>(() => storageService);

    final settingsController = await AppSettingsController.init(storageService);
    sl.registerLazySingleton<AppSettingsController>(() => settingsController);
  }

  // ── Data Sources ───────────────────────────────────────────────────────────

  static void _registerDataSources() {
    sl.registerLazySingleton<RemoteLocationSource>(
      () => RemoteLocationSource(),
    );
    sl.registerLazySingleton<LocalLocationSource>(
      () => const LocalLocationSource(),
    );
    sl.registerLazySingleton<RemoteWeatherSource>(() => RemoteWeatherSource());
    sl.registerLazySingleton<LocalWeatherSource>(
      () => const LocalWeatherSource(),
    );
  }

  // ── Repositories ───────────────────────────────────────────────────────────

  static void _registerRepositories() {
    sl.registerLazySingleton<LocationRepository>(
      () => LocationRepositoryImpl(
        remoteSource: sl<RemoteLocationSource>(),
        localSource: sl<LocalLocationSource>(),
      ),
    );
    sl.registerLazySingleton<WeatherRepository>(
      () => WeatherRepositoryImpl(
        remoteSource: sl<RemoteWeatherSource>(),
        localSource: sl<LocalWeatherSource>(),
      ),
    );
  }

  // ── Use Cases ──────────────────────────────────────────────────────────────

  static void _registerUseCases() {
    sl.registerLazySingleton(
      () => SearchLocationsUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => GetCurrentLocationUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => SaveLocationUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => UpdateLocationUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => SetActiveLocationUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => GetAllLocationsUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => GetActiveLocationUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => LocationExistsUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => DeleteLocationUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(
      () => ClearAllLocationsUseCase(sl<LocationRepository>()),
    );
    sl.registerLazySingleton(() => GetWeatherUseCase(sl<WeatherRepository>()));
  }

  // ── Blocs ──────────────────────────────────────────────────────────────────

  static void _registerNotifications() {
    sl.registerLazySingleton<NotificationService>(() => NotificationService());
    sl.registerLazySingleton<WeatherNotificationManager>(
      () => WeatherNotificationManager(
        notificationService: sl<NotificationService>(),
        settingsController: sl<AppSettingsController>(),
      ),
    );
  }

  static void _registerBlocs() {
    sl.registerFactory(
      () => LocationBloc(
        getCurrentLocation: sl<GetCurrentLocationUseCase>(),
        getAllLocations: sl<GetAllLocationsUseCase>(),
        getActiveLocation: sl<GetActiveLocationUseCase>(),
        setActiveLocation: sl<SetActiveLocationUseCase>(),
        searchLocations: sl<SearchLocationsUseCase>(),
        saveLocation: sl<SaveLocationUseCase>(),
        updateLocation: sl<UpdateLocationUseCase>(),
        locationExists: sl<LocationExistsUseCase>(),
        deleteLocation: sl<DeleteLocationUseCase>(),
        clearAllLocations: sl<ClearAllLocationsUseCase>(),
      ),
    );
    sl.registerFactory(
      () => WeatherBloc(
        getActiveLocation: sl<GetActiveLocationUseCase>(),
        getWeather: sl<GetWeatherUseCase>(),
        weatherNotificationManager: sl<WeatherNotificationManager>(),
      ),
    );
  }
}
