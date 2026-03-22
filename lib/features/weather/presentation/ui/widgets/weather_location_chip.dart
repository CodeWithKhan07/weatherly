import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_glass_panel.dart';

class WeatherLocationChip extends StatelessWidget {
  const WeatherLocationChip({
    super.key,
    required this.label,
    required this.availableLocations,
    required this.activeLocationId,
    required this.onTap,
    required this.onLocationSelected,
  });

  static const String _manageValue = '__manage_locations__';

  final String label;
  final List<LocationEntity> availableLocations;
  final String? activeLocationId;
  final VoidCallback onTap;
  final ValueChanged<LocationEntity> onLocationSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return WeatherGlassPanel(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
      radius: 20,
      child: Row(
        children: [
          Icon(Icons.location_on_rounded, size: 18, color: colors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  child: Text(
                    label,
                    key: ValueKey(label),
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ),
          ),
          PopupMenuButton<String>(
            tooltip: 'Switch location',
            padding: EdgeInsets.zero,
            icon: Icon(Icons.expand_more_rounded, color: colors.primary),
            onSelected: (value) {
              if (value == _manageValue) {
                onTap();
                return;
              }

              for (final location in availableLocations) {
                if (location.id == value) {
                  onLocationSelected(location);
                  return;
                }
              }
            },
            itemBuilder: (context) {
              final items = <PopupMenuEntry<String>>[];

              if (availableLocations.isEmpty) {
                items.add(
                  const PopupMenuItem<String>(
                    enabled: false,
                    value: 'empty',
                    child: Text('No saved locations yet'),
                  ),
                );
              } else {
                for (final location in availableLocations) {
                  final isActive = location.id == activeLocationId;
                  items.add(
                    PopupMenuItem<String>(
                      value: location.id,
                      child: Row(
                        children: [
                          Icon(
                            isActive
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            size: 18,
                            color: isActive
                                ? colors.secondary
                                : palette.navInactive,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              location.displayName,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              }

              items.add(const PopupMenuDivider(height: 8));
              items.add(
                const PopupMenuItem<String>(
                  value: _manageValue,
                  child: Row(
                    children: [
                      Icon(Icons.manage_accounts_rounded, size: 18),
                      SizedBox(width: 10),
                      Text('Manage locations'),
                    ],
                  ),
                ),
              );

              return items;
            },
          ),
        ],
      ),
    );
  }
}
