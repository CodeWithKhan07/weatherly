import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_floating_icon.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_primary_button.dart';

class WeatherFailureView extends StatelessWidget {
  const WeatherFailureView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final Future<void> Function() onRetry;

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
                '${AppConstants.iconsPath}not_available.svg',
                width: 84,
                height: 84,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Weather unavailable',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: palette.mutedText),
            ),
            const SizedBox(height: 24),
            WeatherPrimaryButton(
              label: 'Try Again',
              onTap: () {
                onRetry();
              },
            ),
          ],
        ),
      ),
    );
  }
}
