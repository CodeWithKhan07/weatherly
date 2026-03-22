import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:weatherly/core/exceptions/app_exceptions.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/weather/data/data_source/local/local_weather_source.dart';
import 'package:weatherly/features/weather/data/data_source/remote/remote_weather_source.dart';
import 'package:weatherly/features/weather/domain/entity/weather_load_result.dart';
import 'package:weatherly/features/weather/domain/repository/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  const WeatherRepositoryImpl({
    required this.remoteSource,
    required this.localSource,
  });

  final RemoteWeatherSource remoteSource;
  final LocalWeatherSource localSource;

  @override
  Future<WeatherLoadResult> getWeather({
    required LocationEntity location,
    bool forceRefresh = false,
  }) async {
    final cached = localSource.getWeather(location.id);
    final hasFreshCache = localSource.isCacheFresh(location.id);

    if (!forceRefresh && cached != null && hasFreshCache) {
      return WeatherLoadResult(
        weather: cached.toEntity(),
        source: WeatherLoadSource.cache,
      );
    }

    try {
      final fresh = await remoteSource.getWeather(location);
      await localSource.saveWeather(location.id, fresh);
      return WeatherLoadResult(
        weather: fresh.toEntity(),
        source: WeatherLoadSource.remote,
      );
    } on AppException catch (e) {
      if (cached != null) {
        return WeatherLoadResult(
          weather: cached.toEntity(),
          source: WeatherLoadSource.cacheFallback,
          notice: _fallbackNotice(e, cached.fetchedAt),
        );
      }
      rethrow;
    } catch (e) {
      debugPrint('Unexpected error fetching weather: $e');
      if (cached != null) {
        return WeatherLoadResult(
          weather: cached.toEntity(),
          source: WeatherLoadSource.cacheFallback,
          notice: _genericFallbackNotice(cached.fetchedAt),
        );
      }
      rethrow;
    }
  }

  String _fallbackNotice(AppException error, DateTime fetchedAt) {
    final cacheAge = _cacheAgeLabel(fetchedAt);

    if (error is NoInternetException || error is TimeoutException) {
      return 'No internet. Showing saved weather from $cacheAge.';
    }

    return 'Live weather could not be refreshed. Showing saved weather from $cacheAge.';
  }

  String _genericFallbackNotice(DateTime fetchedAt) {
    return 'Showing saved weather from ${_cacheAgeLabel(fetchedAt)}.';
  }

  String _cacheAgeLabel(DateTime fetchedAt) {
    final diff = DateTime.now().difference(fetchedAt);

    if (diff.inMinutes <= 0) {
      return 'just now';
    }
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    }
    if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    }

    return DateFormat('MMM d, h:mm a').format(fetchedAt);
  }
}
