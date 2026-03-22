import 'package:flutter/material.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_widgets.dart';

/// Reusable summary card shared by hourly and weekly weather tabs.
/// Replaces the duplicate `_HourlySummaryCard` and `_WeeklySummaryCard`.
class WeatherSummaryCard extends StatelessWidget {
  const WeatherSummaryCard({
    super.key,
    required this.weatherCode,
    required this.assetName,
    required this.children,
  });

  final int weatherCode;
  final String assetName;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return WeatherGlassPanel(
      child: Row(
        children: [
          WeatherGlassPanel(
            padding: const EdgeInsets.all(12),
            radius: 20,
            child: WeatherConditionIcon(
              assetName: assetName,
              weatherCode: weatherCode,
              width: 44,
              height: 44,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}
