import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/notifications/weather_notification_manager.dart';
import 'package:weatherly/features/location/domain/usecase/get_active_location_usecase.dart';
import 'package:weatherly/features/weather/domain/usecase/get_weather_usecase.dart';

import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc({
    required GetActiveLocationUseCase getActiveLocation,
    required GetWeatherUseCase getWeather,
    required WeatherNotificationManager weatherNotificationManager,
  }) : _getActiveLocation = getActiveLocation,
       _getWeather = getWeather,
       _weatherNotificationManager = weatherNotificationManager,
       super(const WeatherInitial()) {
    on<WeatherStarted>(_onStarted);
    on<WeatherLoadRequested>(_onLoadRequested);
  }

  final GetActiveLocationUseCase _getActiveLocation;
  final GetWeatherUseCase _getWeather;
  final WeatherNotificationManager _weatherNotificationManager;

  Timer? _autoRefreshTimer;

  Future<void> _onStarted(
    WeatherStarted event,
    Emitter<WeatherState> emit,
  ) async {
    _autoRefreshTimer?.cancel();
    _autoRefreshTimer = Timer.periodic(
      AppConstants.weatherAutoRefreshInterval,
      (_) => add(
        const WeatherLoadRequested(forceRefresh: true, showLoader: false),
      ),
    );

    add(const WeatherLoadRequested(forceRefresh: true));
  }

  Future<void> _onLoadRequested(
    WeatherLoadRequested event,
    Emitter<WeatherState> emit,
  ) async {
    final activeLocation = _getActiveLocation();
    if (activeLocation == null) {
      emit(const WeatherNoActiveLocation());
      return;
    }

    final previousLoaded = state is WeatherLoaded
        ? state as WeatherLoaded
        : null;
    final canSoftRefresh =
        previousLoaded != null &&
        previousLoaded.location.id == activeLocation.id &&
        !event.showLoader;

    if (canSoftRefresh) {
      emit(previousLoaded.copyWith(isRefreshing: true, clearNotice: true));
    } else {
      emit(const WeatherLoading());
    }

    try {
      final result = await _getWeather(
        location: activeLocation,
        forceRefresh: event.forceRefresh,
      );

      emit(
        WeatherLoaded(
          location: activeLocation,
          weather: result.weather,
          notice: result.notice,
          isUsingCachedData: result.isUsingCachedData,
        ),
      );

      // Trigger weather notifications on successful load
      _weatherNotificationManager.onWeatherUpdated(result.weather);
    } on Exception catch (e) {
      if (canSoftRefresh) {
        emit(
          previousLoaded.copyWith(isRefreshing: false, notice: e.toString()),
        );
        return;
      }

      emit(WeatherFailure(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _autoRefreshTimer?.cancel();
    return super.close();
  }
}
