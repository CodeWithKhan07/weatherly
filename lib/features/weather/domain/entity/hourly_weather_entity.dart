class HourlyForecastEntity {
  const HourlyForecastEntity({
    required this.time,
    required this.temperature,
    required this.weatherCode,
    required this.precipitationProbability,
    required this.windSpeed,
    required this.isDay,
  });

  final DateTime time;
  final double temperature;
  final int weatherCode;
  final int precipitationProbability;
  final double windSpeed;
  final bool isDay;
}
