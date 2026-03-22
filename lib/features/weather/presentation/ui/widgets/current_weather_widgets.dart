import 'package:flutter/material.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';

class CurrentHeroCard extends StatelessWidget {
  const CurrentHeroCard({
    super.key,
    required this.settings,
    required this.weatherCode,
    required this.conditionLabel,
    required this.conditionAsset,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.precipitation,
    required this.cloudCover,
  });

  final AppSettingsController settings;
  final int weatherCode;
  final String conditionLabel;
  final String conditionAsset;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double precipitation;
  final int cloudCover;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return WeatherGlassPanel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeatherGlassPanel(
                padding: const EdgeInsets.all(14),
                radius: 22,
                child: WeatherConditionIcon(
                  assetName: conditionAsset,
                  weatherCode: weatherCode,
                  width: AppConstants.weatherIconSize,
                  height: AppConstants.weatherIconSize,
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      child: Text(
                        settings.formatTemperature(temperature),
                        key: ValueKey<int>(temperature.round()),
                        style: Theme.of(context).textTheme.displayMedium,
                      ),
                    ),
                    Text(
                      conditionLabel,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Feels like ${settings.formatTemperature(feelsLike)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: palette.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: HeroStat(
                  label: 'Humidity',
                  value: formatPercent(humidity),
                  progress: humidity / 100,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HeroStat(
                  label: 'Rain now',
                  value: settings.formatPrecipitation(precipitation),
                  progress: (precipitation / AppConstants.precipitationMeterMax)
                      .clamp(0.0, 1.0),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HeroStat(
                  label: 'Clouds',
                  value: formatPercent(cloudCover),
                  progress: cloudCover / 100,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HeroStat extends StatelessWidget {
  const HeroStat({
    super.key,
    required this.label,
    required this.value,
    required this.progress,
  });

  final String label;
  final String value;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
        ),
        const SizedBox(height: 8),
        WeatherAnimatedMeter(value: progress),
      ],
    );
  }
}

class CurrentQuickStats extends StatelessWidget {
  const CurrentQuickStats({
    super.key,
    required this.settings,
    required this.windSpeed,
    required this.visibility,
    required this.pressure,
  });

  final AppSettingsController settings;
  final double windSpeed;
  final double visibility;
  final double pressure;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 420;
        final cardWidth = isWide
            ? (constraints.maxWidth - 24) / 3
            : (constraints.maxWidth - 12) / 2;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            SizedBox(
              width: cardWidth,
              child: QuickStatChip(
                label: 'Wind',
                value: settings.formatWind(windSpeed),
                progress: (windSpeed / AppConstants.windMeterMaxKmh).clamp(
                  0.0,
                  1.0,
                ),
                icon: Icons.air_rounded,
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: QuickStatChip(
                label: 'Visibility',
                value: settings.formatVisibility(visibility),
                progress: (visibility / AppConstants.visibilityMeterMax).clamp(
                  0.0,
                  1.0,
                ),
                icon: Icons.visibility_rounded,
              ),
            ),
            SizedBox(
              width: cardWidth,
              child: QuickStatChip(
                label: 'Pressure',
                value: settings.formatPressure(pressure),
                progress:
                    ((pressure - AppConstants.pressureMeterBase) /
                            AppConstants.pressureMeterRange)
                        .clamp(0.0, 1.0),
                icon: Icons.speed_rounded,
              ),
            ),
          ],
        );
      },
    );
  }
}

class QuickStatChip extends StatelessWidget {
  const QuickStatChip({
    super.key,
    required this.label,
    required this.value,
    required this.progress,
    required this.icon,
  });

  final String label;
  final String value;
  final double progress;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return WeatherGlassPanel(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: colors.primary),
          const SizedBox(height: 12),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
          ),
          const SizedBox(height: 10),
          WeatherAnimatedMeter(value: progress),
        ],
      ),
    );
  }
}

class SunRainCard extends StatelessWidget {
  const SunRainCard({
    super.key,
    required this.settings,
    required this.sunrise,
    required this.sunset,
    required this.precipitationSum,
    required this.uvIndexMax,
  });

  final AppSettingsController settings;
  final DateTime sunrise;
  final DateTime sunset;
  final double precipitationSum;
  final double uvIndexMax;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return WeatherGlassPanel(
      child: Row(
        children: [
          Expanded(
            child: DayPartTile(
              title: 'Sunrise',
              value: formatClock(sunrise),
              caption: 'Rain ${settings.formatPrecipitation(precipitationSum)}',
            ),
          ),
          Container(width: 1, height: 76, color: palette.glassBorder),
          Expanded(
            child: DayPartTile(
              title: 'Sunset',
              value: formatClock(sunset),
              caption: 'UV max ${formatUv(uvIndexMax)}',
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}

class DayPartTile extends StatelessWidget {
  const DayPartTile({
    super.key,
    required this.title,
    required this.value,
    required this.caption,
    this.textAlign = TextAlign.start,
  });

  final String title;
  final String value;
  final String caption;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        crossAxisAlignment: textAlign == TextAlign.end
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            title,
            textAlign: textAlign,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            textAlign: textAlign,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            caption,
            textAlign: textAlign,
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ],
      ),
    );
  }
}
