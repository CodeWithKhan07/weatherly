import 'package:flutter/material.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/weather/presentation/bloc/weather_state.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/hourly_weather_widgets.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_summary_card.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_tab_scaffold.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';

class HourlyWeatherTab extends StatelessWidget {
  const HourlyWeatherTab({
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
      title: 'Hourly Forecast',
      subtitle: 'Your next 24 hours',
      state: state,
      locations: locations,
      onManageLocations: onManageLocations,
      onLocationSelected: onLocationSelected,
      onRefresh: onRefresh,
      loadedBuilder: (loaded) => _HourlyLoadedView(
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

class _HourlyLoadedView extends StatelessWidget {
  const _HourlyLoadedView({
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
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final current = state.weather.current;
    final currentCondition = weatherConditionFor(
      current.weatherCode,
      current.isDay,
    );
    final hourlyItems = state.weather.hourly
        .take(AppConstants.forecastHours)
        .toList();
    final peakRain = hourlyItems.fold<int>(
      0,
      (highest, hour) => hour.precipitationProbability > highest
          ? hour.precipitationProbability
          : highest,
    );
    final strongestWind = hourlyItems.fold<double>(
      0,
      (highest, hour) => hour.windSpeed > highest ? hour.windSpeed : highest,
    );

    return WeatherScrollScaffold(
      title: 'Hourly Forecast',
      subtitle: 'Next ${hourlyItems.length} hours',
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
          child: WeatherSummaryCard(
            weatherCode: current.weatherCode,
            assetName: currentCondition.assetName,
            children: [
              Text(
                '${settings.formatTemperature(current.temperature)} now',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                '${currentCondition.label} \u2022 ${formatUpdatedAt(state.weather.fetchedAt)}',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
              ),
              const SizedBox(height: 10),
              Text(
                'Peak rain $peakRain% \u2022 Wind up to ${settings.formatWind(strongestWind)}',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 22)),
        const SliverToBoxAdapter(
          child: WeatherSectionTitle(
            title: 'Hour by hour',
            caption: 'Pulled live',
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final hour = hourlyItems[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: HourlyForecastTile(
                  settings: settings,
                  hour: hour,
                  isNow: index == 0,
                ),
              );
            }, childCount: hourlyItems.length),
          ),
        ),
      ],
    );
  }
}
