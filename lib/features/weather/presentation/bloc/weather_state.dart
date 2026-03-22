import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/weather/domain/entity/weather_entity.dart';

sealed class WeatherState {
  const WeatherState();
}

final class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

final class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

final class WeatherNoActiveLocation extends WeatherState {
  const WeatherNoActiveLocation();
}

final class WeatherLoaded extends WeatherState {
  const WeatherLoaded({
    required this.location,
    required this.weather,
    this.isRefreshing = false,
    this.notice,
    this.isUsingCachedData = false,
  });

  final LocationEntity location;
  final WeatherEntity weather;
  final bool isRefreshing;
  final String? notice;
  final bool isUsingCachedData;

  WeatherLoaded copyWith({
    LocationEntity? location,
    WeatherEntity? weather,
    bool? isRefreshing,
    String? notice,
    bool? isUsingCachedData,
    bool clearNotice = false,
  }) {
    return WeatherLoaded(
      location: location ?? this.location,
      weather: weather ?? this.weather,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      notice: clearNotice ? null : notice ?? this.notice,
      isUsingCachedData: isUsingCachedData ?? this.isUsingCachedData,
    );
  }
}

final class WeatherFailure extends WeatherState {
  const WeatherFailure(this.message);

  final String message;
}
