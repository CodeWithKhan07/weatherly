import 'package:flutter/material.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/weather/presentation/bloc/weather_state.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/current_weather_widgets.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_tab_scaffold.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';

class CurrentWeatherTab extends StatelessWidget {
  const CurrentWeatherTab({
    super.key,
    required this.state,
    required this.settings,
    required this.locations,
    required this.onManageLocations,
    required this.onLocationSelected,
    required this.onRefresh,
  });

  final WeatherState state;
  final AppSettingsController settings;
  final List<LocationEntity> locations;
  final VoidCallback onManageLocations;
  final ValueChanged<LocationEntity> onLocationSelected;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return WeatherTabScaffold(
      title: 'Current Weather',
      subtitle: 'Live conditions for your active city',
      state: state,
      locations: locations,
      onManageLocations: onManageLocations,
      onLocationSelected: onLocationSelected,
      onRefresh: onRefresh,
      loadedBuilder: (loaded) => _CurrentLoadedView(
        state: loaded,
        settings: settings,
        locations: locations,
        onManageLocations: onManageLocations,
        onLocationSelected: onLocationSelected,
        onRefresh: onRefresh,
      ),
    );
  }
}

class _CurrentLoadedView extends StatelessWidget {
  const _CurrentLoadedView({
    required this.state,
    required this.settings,
    required this.locations,
    required this.onManageLocations,
    required this.onLocationSelected,
    required this.onRefresh,
  });

  final WeatherLoaded state;
  final AppSettingsController settings;
  final List<LocationEntity> locations;
  final VoidCallback onManageLocations;
  final ValueChanged<LocationEntity> onLocationSelected;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final weather = state.weather;
    final current = weather.current;
    final today = weather.daily.first;
    final condition = weatherConditionFor(current.weatherCode, current.isDay);

    return WeatherScrollScaffold(
      title: 'Current Weather',
      subtitle: formatUpdatedAt(weather.fetchedAt),
      locationLabel: state.location.displayName,
      availableLocations: locations,
      activeLocationId: state.location.id,
      onManageLocations: onManageLocations,
      onLocationSelected: onLocationSelected,
      onRefresh: onRefresh,
      isRefreshing: state.isRefreshing,
      notice: state.notice,
      scene: weatherSceneFor(current.weatherCode),
      slivers: [
        weatherBoxSliver(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: CurrentHeroCard(
            settings: settings,
            weatherCode: current.weatherCode,
            conditionLabel: condition.label,
            conditionAsset: condition.assetName,
            temperature: current.temperature,
            feelsLike: current.apparentTemperature,
            humidity: current.humidity,
            precipitation: current.precipitation,
            cloudCover: current.cloudCover,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 22)),
        const SliverToBoxAdapter(
          child: WeatherSectionTitle(
            title: 'Today at a Glance',
            caption: 'Live metrics',
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 166,
            ),
            delegate: SliverChildListDelegate([
              WeatherMetricCard(
                label: 'Humidity',
                value: formatPercent(current.humidity),
                assetName: 'humidity.svg',
              ),
              WeatherMetricCard(
                label: 'Wind Speed',
                value: settings.formatWind(current.windSpeed),
                assetName: 'wind.svg',
                footnote: '${current.windDirection}° direction',
              ),
              WeatherMetricCard(
                label: 'Visibility',
                value: settings.formatVisibility(current.visibility),
                assetName: 'visibility.svg',
              ),
              WeatherMetricCard(
                label: 'Pressure',
                value: settings.formatPressure(current.pressure),
                assetName: 'pressure.svg',
              ),
              WeatherMetricCard(
                label: 'UV Max',
                value: formatUv(today.uvIndexMax),
                assetName: 'uv_index.svg',
              ),
              WeatherMetricCard(
                label: 'Cloud Cover',
                value: formatPercent(current.cloudCover),
                assetName: 'overcast.svg',
              ),
            ]),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 22)),
        const SliverToBoxAdapter(
          child: WeatherSectionTitle(
            title: 'Sun and Rain',
            caption: 'For today',
          ),
        ),
        weatherBoxSliver(
          child: SunRainCard(
            settings: settings,
            sunrise: today.sunrise,
            sunset: today.sunset,
            precipitationSum: today.precipitationSum,
            uvIndexMax: today.uvIndexMax,
          ),
        ),
      ],
    );
  }
}
