sealed class AppException implements Exception {
  final String message;
  const AppException(this.message);

  @override
  String toString() => message;
}

// --- Network ---

final class NoInternetException extends AppException {
  const NoInternetException()
    : super('No internet connection. Check your network and try again.');
}

final class TimeoutException extends AppException {
  const TimeoutException()
    : super('Request timed out. Check your connection and try again.');
}

final class ServerException extends AppException {
  final int? statusCode;
  const ServerException({
    this.statusCode,
    String message = 'Server error. Try again later.',
  }) : super(message);
}

final class UnknownNetworkException extends AppException {
  const UnknownNetworkException()
    : super('Something went wrong. Please try again.');
}

// --- Location ---

final class LocationPermissionDeniedException extends AppException {
  const LocationPermissionDeniedException()
    : super(
        'Location permission denied. Enable it in settings to auto-detect your city.',
      );
}

final class LocationPermissionPermanentlyDeniedException extends AppException {
  const LocationPermissionPermanentlyDeniedException()
    : super(
        'Location permission permanently denied. Please enable it from app settings.',
      );
}

final class LocationServiceDisabledException extends AppException {
  const LocationServiceDisabledException()
    : super('Location services are disabled. Please enable GPS.');
}

final class LocationFetchException extends AppException {
  const LocationFetchException()
    : super('Could not determine your location. Try again or search manually.');
}

// --- Weather ---

final class WeatherParseException extends AppException {
  const WeatherParseException()
    : super('Could not read weather data. Try again later.');
}

final class WeatherNotFoundException extends AppException {
  const WeatherNotFoundException()
    : super('No weather data found for this location.');
}

// --- Geocoding / Search ---

final class GeocodingException extends AppException {
  const GeocodingException() : super('City search failed. Try again.');
}

final class NoCitiesFoundException extends AppException {
  const NoCitiesFoundException()
    : super('No cities found. Try a different search term.');
}
