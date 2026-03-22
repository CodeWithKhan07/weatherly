import 'package:flutter/material.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/weather/presentation/bloc/weather_state.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_summary_card.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_tab_scaffold.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weekly_weather_widgets.dart';

class WeeklyWeatherTab extends StatelessWidget {
  const WeeklyWeatherTab({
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
      title: 'Weekly Outlook',
      subtitle: 'Your next 7 days',
      state: state,
      locations: locations,
      onManageLocations: onManageLocations,
      onLocationSelected: onLocationSelected,
      onRefresh: onRefresh,
      loadedBuilder: (loaded) => _WeeklyLoadedView(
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

class _WeeklyLoadedView extends StatelessWidget {
  const _WeeklyLoadedView({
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
    final dailyItems = state.weather.daily
        .take(AppConstants.forecastDays)
        .toList();
    final today = dailyItems.first;
    final todayCondition = weatherConditionFor(today.weatherCode, true);
    final overallMin = dailyItems
        .map((day) => day.minTemperature)
        .reduce((left, right) => left < right ? left : right);
    final overallMax = dailyItems
        .map((day) => day.maxTemperature)
        .reduce((left, right) => left > right ? left : right);

    return WeatherScrollScaffold(
      title: 'Weekly Outlook',
      subtitle: 'Next ${dailyItems.length} days',
      locationLabel: state.location.displayName,
      availableLocations: locations,
      activeLocationId: state.location.id,
      onManageLocations: onManageLocations,
      onLocationSelected: onLocationSelected,
      onRefresh: onRefresh,
      isRefreshing: state.isRefreshing,
      notice: state.notice,
      scene: weatherSceneFor(today.weatherCode),
      slivers: [
        weatherBoxSliver(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: WeatherSummaryCard(
            weatherCode: today.weatherCode,
            assetName: todayCondition.assetName,
            children: [
              Text(
                formatFullDay(today.date),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Text(
                'High ${settings.formatTemperature(today.maxTemperature)} \u2022 Low ${settings.formatTemperature(today.minTemperature)}',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 6),
              Text(
                '${todayCondition.label} with rain around ${settings.formatPrecipitation(today.precipitationSum)} today.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
              ),
            ],
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 22)),
        const SliverToBoxAdapter(
          child: WeatherSectionTitle(
            title: '7-day forecast',
            caption: 'Daily swing',
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final day = dailyItems[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: WeeklyForecastTile(
                  settings: settings,
                  day: day,
                  overallMin: overallMin,
                  overallMax: overallMax,
                ),
              );
            }, childCount: dailyItems.length),
          ),
        ),
      ],
    );
  }
}
