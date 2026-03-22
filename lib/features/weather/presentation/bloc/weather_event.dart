sealed class WeatherEvent {
  const WeatherEvent();
}

final class WeatherStarted extends WeatherEvent {
  const WeatherStarted();
}

final class WeatherLoadRequested extends WeatherEvent {
  const WeatherLoadRequested({
    this.forceRefresh = false,
    this.showLoader = true,
  });

  final bool forceRefresh;
  final bool showLoader;
}
