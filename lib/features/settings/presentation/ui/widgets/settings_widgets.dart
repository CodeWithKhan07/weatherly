import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: palette.glass,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: palette.glassBorder),
        boxShadow: [
          BoxShadow(
            color: palette.glassShadow,
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class UnitTile<T extends Enum> extends StatelessWidget {
  const UnitTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.values,
    required this.labelBuilder,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final T value;
  final List<T> values;
  final String Function(T value) labelBuilder;
  final Future<void> Function(T value) onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: palette.glassStrong,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: colors.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
                ),
              ],
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              borderRadius: BorderRadius.circular(18),
              dropdownColor: Color.alphaBlend(
                palette.glassStrong,
                Theme.of(context).colorScheme.surface,
              ),
              items: values
                  .map(
                    (option) => DropdownMenuItem<T>(
                      value: option,
                      child: Text(labelBuilder(option)),
                    ),
                  )
                  .toList(),
              onChanged: (selected) {
                if (selected != null) onChanged(selected);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsPreview extends StatelessWidget {
  const SettingsPreview({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return SettingsSection(
      title: 'Preview',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Temperature: ${settings.formatTemperature(23)}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Wind: ${settings.formatWind(18)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Rain: ${settings.formatPrecipitation(3.8)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Visibility: ${settings.formatVisibility(8500)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Pressure: ${settings.formatPressure(1015)}',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          Text(
            'Changes here update the whole app immediately.',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
          ),
        ],
      ),
    );
  }
}

class SettingsInfoBanner extends StatelessWidget {
  const SettingsInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: palette.warningBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: palette.glassBorder),
      ),
      child: Row(
        children: [
          Icon(
            Icons.dark_mode_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Weatherly now supports a full dark theme across weather, location, and splash screens.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: palette.warningText),
            ),
          ),
        ],
      ),
    );
  }
}
