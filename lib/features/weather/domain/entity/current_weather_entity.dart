class CurrentWeatherEntity {
  const CurrentWeatherEntity({
    required this.temperature,
    required this.apparentTemperature,
    required this.humidity,
    required this.weatherCode,
    required this.windSpeed,
    required this.windDirection,
    required this.cloudCover,
    required this.visibility,
    required this.pressure,
    required this.precipitation,
    required this.isDay,
  });

  final double temperature;
  final double apparentTemperature;
  final int humidity;
  final int weatherCode;
  final double windSpeed;
  final int windDirection;
  final int cloudCover;
  final double visibility;
  final double pressure;
  final double precipitation;
  final bool isDay;
}
