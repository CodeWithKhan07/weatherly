import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_glass_panel.dart';

class WeatherPrimaryButton extends StatelessWidget {
  const WeatherPrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: WeatherGlassPanel(
        color: palette.glassStrong,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
