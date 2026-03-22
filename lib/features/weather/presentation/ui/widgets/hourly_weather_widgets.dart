import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/weather/domain/entity/hourly_weather_entity.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';

class HourlyForecastTile extends StatelessWidget {
  const HourlyForecastTile({
    super.key,
    required this.settings,
    required this.hour,
    required this.isNow,
  });

  final AppSettingsController settings;
  final HourlyForecastEntity hour;
  final bool isNow;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final condition = weatherConditionFor(hour.weatherCode, hour.isDay);

    return WeatherGlassPanel(
      child: Row(
        children: [
          SizedBox(
            width: 62,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatClock(hour.time),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  isNow ? 'Now' : formatWeekday(hour.time),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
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
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: WeatherAnimatedMeter(
                        value: hour.precipitationProbability / 100,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Rain ${formatPercent(hour.precipitationProbability)}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Wind ${settings.formatWind(hour.windSpeed)}',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            settings.formatTemperature(hour.temperature),
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}
