import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_theme.dart';

class WeatherSectionTitle extends StatelessWidget {
  const WeatherSectionTitle({super.key, required this.title, this.caption});

  final String title;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          if (caption != null)
            Text(
              caption!,
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: palette.mutedText),
            ),
        ],
      ),
    );
  }
}
