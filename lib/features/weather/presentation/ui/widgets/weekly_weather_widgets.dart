import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/weather/domain/entity/daily_weather_entity.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';

class WeeklyForecastTile extends StatelessWidget {
  const WeeklyForecastTile({
    super.key,
    required this.settings,
    required this.day,
    required this.overallMin,
    required this.overallMax,
  });

  final AppSettingsController settings;
  final DailyForecastEntity day;
  final double overallMin;
  final double overallMax;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final condition = weatherConditionFor(day.weatherCode, true);
    final safeRange = (overallMax - overallMin).abs() < 0.1
        ? 1.0
        : overallMax - overallMin;
    final startFraction = ((day.minTemperature - overallMin) / safeRange).clamp(
      0.0,
      1.0,
    );
    final endFraction = ((day.maxTemperature - overallMin) / safeRange).clamp(
      0.0,
      1.0,
    );

    return WeatherGlassPanel(
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 90,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      formatWeekday(day.date),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatFullDay(day.date),
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SvgPicture.asset(
                '${AppConstants.iconsPath}${condition.assetName}',
                width: 34,
                height: 34,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      condition.label,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rain ${formatPercent(day.precipitationProbabilityMax)} • Wind ${settings.formatWind(day.maxWindSpeed)}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
                    ),
                    const SizedBox(height: 10),
                    TemperatureBand(
                      startFraction: startFraction,
                      endFraction: endFraction,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    settings.formatTemperature(day.maxTemperature),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    settings.formatTemperature(day.minTemperature),
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Sunrise ${formatClock(day.sunrise)}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              Expanded(
                child: Text(
                  'Sunset ${formatClock(day.sunset)}',
                  textAlign: TextAlign.end,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class TemperatureBand extends StatelessWidget {
  const TemperatureBand({
    super.key,
    required this.startFraction,
    required this.endFraction,
  });

  final double startFraction;
  final double endFraction;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return SizedBox(
      height: 8,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: palette.glassStrong,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 750),
                curve: Curves.easeOutCubic,
                tween: Tween<double>(begin: 0, end: 1),
                builder: (context, progress, _) {
                  final animatedStart = lerpDouble(0, startFraction, progress)!;
                  final animatedWidth = lerpDouble(
                    0,
                    endFraction - startFraction,
                    progress,
                  )!;

                  return Positioned(
                    left: constraints.maxWidth * animatedStart,
                    child: Container(
                      width: constraints.maxWidth * animatedWidth,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).colorScheme.secondary,
                            Theme.of(context).colorScheme.primary,
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
