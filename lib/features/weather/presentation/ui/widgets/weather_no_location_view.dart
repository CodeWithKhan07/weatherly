import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_floating_icon.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_primary_button.dart';

class WeatherNoLocationView extends StatelessWidget {
  const WeatherNoLocationView({super.key, required this.onManageLocations});

  final VoidCallback onManageLocations;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            WeatherFloatingIcon(
              amplitude: 6,
              child: SvgPicture.asset(
                '${AppConstants.iconsPath}partly_cloudy_day.svg',
                width: 92,
                height: 92,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Choose a location',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            Text(
              'Add or activate a city to load live weather across all tabs.',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: palette.mutedText),
            ),
            const SizedBox(height: 24),
            WeatherPrimaryButton(
              label: 'Manage Locations',
              onTap: onManageLocations,
            ),
          ],
        ),
      ),
    );
  }
}
