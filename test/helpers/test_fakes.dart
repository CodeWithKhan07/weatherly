import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/domain/repository/location_repository.dart';
import 'package:weatherly/features/weather/domain/entity/current_weather_entity.dart';
import 'package:weatherly/features/weather/domain/entity/daily_weather_entity.dart';
import 'package:weatherly/features/weather/domain/entity/hourly_weather_entity.dart';
import 'package:weatherly/features/weather/domain/entity/weather_entity.dart';
import 'package:weatherly/features/weather/domain/entity/weather_load_result.dart';
import 'package:weatherly/features/weather/domain/repository/weather_repository.dart';

LocationEntity makeLocation({
  String id = 'loc-1',
  double lat = 32.0,
  double lon = 73.0,
  String name = 'Jhelum',
  String? country = 'Pakistan',
  String? region = 'Punjab',
  bool isActive = false,
}) {
  return LocationEntity(
    id: id,
    lat: lat,
    lon: lon,
    name: name,
    country: country,
    region: region,
    isActive: isActive,
  );
}

WeatherEntity makeWeather({
  int weatherCode = 0,
  bool isDay = true,
  DateTime? fetchedAt,
}) {
  final now = DateTime(2026, 3, 20, 9);

  return WeatherEntity(
    cityName: 'Jhelum',
    latitude: 32.0,
    longitude: 73.0,
    timezone: 'Asia/Karachi',
    current: CurrentWeatherEntity(
      temperature: 23.0,
      apparentTemperature: 25.0,
      humidity: 60,
      weatherCode: weatherCode,
      windSpeed: 18.0,
      windDirection: 140,
      cloudCover: 35,
      visibility: 8500.0,
      pressure: 1015.0,
      precipitation: 1.4,
      isDay: isDay,
    ),
    hourly: List.generate(
      3,
      (index) => HourlyForecastEntity(
        time: now.add(Duration(hours: index)),
        temperature: 23.0 + index,
        weatherCode: weatherCode,
        precipitationProbability: 20 + index,
        windSpeed: 18.0 + index,
        isDay: isDay,
      ),
    ),
    daily: List.generate(
      3,
      (index) => DailyForecastEntity(
        date: now.add(Duration(days: index)),
        weatherCode: weatherCode,
        maxTemperature: 28.0 + index,
        minTemperature: 18.0 + index,
        sunrise: DateTime(2026, 3, 20 + index, 6, 0),
        sunset: DateTime(2026, 3, 20 + index, 18, 15),
        uvIndexMax: 6.4 + index,
        precipitationProbabilityMax: 25 + index,
        precipitationSum: 2.1 + index,
        maxWindSpeed: 20.0 + index,
      ),
    ),
    fetchedAt: fetchedAt ?? now,
  );
}

class FakeLocationRepository implements LocationRepository {
  FakeLocationRepository({
    List<LocationEntity>? initialLocations,
    this.currentLocation,
    List<LocationEntity>? searchResults,
  }) : _locations = List<LocationEntity>.from(initialLocations ?? const []),
       _searchResults = List<LocationEntity>.from(searchResults ?? const []);

  List<LocationEntity> _locations;
  List<LocationEntity> _searchResults;
  LocationEntity? currentLocation;
  String? lastSearchQuery;

  Exception? searchException;
  Exception? currentLocationException;
  Exception? saveException;
  Exception? updateException;
  Exception? setActiveException;
  Exception? deleteException;
  Exception? clearException;

  void setSearchResults(List<LocationEntity> results) {
    _searchResults = List<LocationEntity>.from(results);
  }

  @override
  Future<List<LocationEntity>> searchLocations(String query) async {
    lastSearchQuery = query;
    if (searchException != null) {
      throw searchException!;
    }
    return List<LocationEntity>.from(_searchResults);
  }

  @override
  Future<LocationEntity> getCurrentLocation() async {
    if (currentLocationException != null) {
      throw currentLocationException!;
    }
    return currentLocation ?? makeLocation(id: 'gps', isActive: true);
  }

  @override
  Future<void> saveLocation(LocationEntity location) async {
    if (saveException != null) {
      throw saveException!;
    }
    _locations = [..._locations, location];
  }

  @override
  Future<void> updateLocation(LocationEntity updated) async {
    if (updateException != null) {
      throw updateException!;
    }
    _locations = _locations
        .map((location) => location.id == updated.id ? updated : location)
        .toList();
  }

  @override
  Future<void> setActiveLocation(LocationEntity location) async {
    if (setActiveException != null) {
      throw setActiveException!;
    }
    _locations = _locations
        .map(
          (item) => item.id == location.id
              ? item.copyWith(isActive: true)
              : item.copyWith(isActive: false),
        )
        .toList();
  }

  @override
  List<LocationEntity> getAllLocations() =>
      List<LocationEntity>.from(_locations);

  @override
  LocationEntity? getActiveLocation() {
    for (final location in _locations) {
      if (location.isActive) {
        return location;
      }
    }
    return null;
  }

  @override
  bool hasAnyLocation() => _locations.isNotEmpty;

  @override
  bool locationExists(double lat, double lon, {String? excludeId}) {
    for (final location in _locations) {
      if (location.id == excludeId) {
        continue;
      }
      if (location.lat == lat && location.lon == lon) {
        return true;
      }
    }
    return false;
  }

  @override
  Future<void> deleteLocation(LocationEntity location) async {
    if (deleteException != null) {
      throw deleteException!;
    }
    _locations = _locations.where((item) => item.id != location.id).toList();
  }

  @override
  Future<void> clearAllLocations() async {
    if (clearException != null) {
      throw clearException!;
    }
    _locations = <LocationEntity>[];
  }
}

class FakeWeatherRepository implements WeatherRepository {
  FakeWeatherRepository({WeatherEntity? weather})
    : weatherToReturn = weather ?? makeWeather();

  WeatherEntity weatherToReturn;
  Exception? exception;
  LocationEntity? lastLocation;
  bool? lastForceRefresh;

  @override
  Future<WeatherLoadResult> getWeather({
    required LocationEntity location,
    bool forceRefresh = false,
  }) async {
    lastLocation = location;
    lastForceRefresh = forceRefresh;
    if (exception != null) {
      throw exception!;
    }
    return WeatherLoadResult(
      weather: weatherToReturn,
      source: WeatherLoadSource.remote,
    );
  }
}
