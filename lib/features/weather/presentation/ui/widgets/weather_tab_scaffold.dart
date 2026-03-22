import 'package:flutter/material.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/weather/presentation/bloc/weather_state.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';

/// Eliminates the duplicated state-switching pattern across all weather tabs.
/// Handles [WeatherFailure], [WeatherNoActiveLocation], loading, and delegates
/// to [loadedBuilder] for [WeatherLoaded].
class WeatherTabScaffold extends StatelessWidget {
  const WeatherTabScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.state,
    required this.locations,
    required this.onManageLocations,
    required this.onLocationSelected,
    required this.onRefresh,
    required this.loadedBuilder,
  });

  final String title;
  final String subtitle;
  final WeatherState state;
  final List<LocationEntity> locations;
  final VoidCallback onManageLocations;
  final ValueChanged<LocationEntity> onLocationSelected;
  final Future<void> Function() onRefresh;
  final Widget Function(WeatherLoaded state) loadedBuilder;

  @override
  Widget build(BuildContext context) {
    return switch (state) {
      WeatherLoaded() => loadedBuilder(state as WeatherLoaded),
      WeatherFailure(:final message) => WeatherScrollScaffold(
        title: title,
        subtitle: subtitle,
        locationLabel: 'No active location',
        availableLocations: locations,
        activeLocationId: null,
        onManageLocations: onManageLocations,
        onLocationSelected: onLocationSelected,
        onRefresh: onRefresh,
        slivers: [
          weatherStatusSliver(
            child: WeatherFailureView(message: message, onRetry: onRefresh),
          ),
        ],
      ),
      WeatherNoActiveLocation() => WeatherScrollScaffold(
        title: title,
        subtitle: subtitle,
        locationLabel: 'No active location',
        availableLocations: locations,
        activeLocationId: null,
        onManageLocations: onManageLocations,
        onLocationSelected: onLocationSelected,
        onRefresh: onRefresh,
        slivers: [
          weatherStatusSliver(
            child: WeatherNoLocationView(onManageLocations: onManageLocations),
          ),
        ],
      ),
      _ => WeatherScrollScaffold(
        title: title,
        subtitle: subtitle,
        locationLabel: 'Loading...',
        availableLocations: locations,
        activeLocationId: null,
        onManageLocations: onManageLocations,
        onLocationSelected: onLocationSelected,
        onRefresh: onRefresh,
        slivers: [weatherStatusSliver(child: WeatherLoadingView())],
      ),
    };
  }
}
