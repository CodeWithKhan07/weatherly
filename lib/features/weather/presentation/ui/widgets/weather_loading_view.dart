import 'package:flutter/material.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_glass_panel.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_shimmer.dart';

class WeatherLoadingView extends StatelessWidget {
  const WeatherLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
        child: WeatherShimmer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              _WeatherLoadingHeroCard(),
              SizedBox(height: 14),
              _WeatherLoadingStatsRow(),
              SizedBox(height: 14),
              _WeatherLoadingForecastCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _WeatherLoadingHeroCard extends StatelessWidget {
  const _WeatherLoadingHeroCard();

  @override
  Widget build(BuildContext context) {
    return WeatherGlassPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeatherShimmerBox(width: 72, height: 72, radius: 22),
              SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WeatherShimmerBox(width: 128, height: 28, radius: 18),
                    SizedBox(height: 10),
                    WeatherShimmerBox(width: 156, height: 18, radius: 12),
                    SizedBox(height: 8),
                    WeatherShimmerBox(width: 118, height: 14, radius: 10),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _WeatherLoadingMiniStat()),
              SizedBox(width: 12),
              Expanded(child: _WeatherLoadingMiniStat()),
              SizedBox(width: 12),
              Expanded(child: _WeatherLoadingMiniStat()),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeatherLoadingMiniStat extends StatelessWidget {
  const _WeatherLoadingMiniStat();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WeatherShimmerBox(width: 56, height: 16, radius: 10),
        SizedBox(height: 8),
        WeatherShimmerBox(width: 72, height: 12, radius: 8),
        SizedBox(height: 10),
        WeatherShimmerBox(width: double.infinity, height: 6, radius: 999),
      ],
    );
  }
}

class _WeatherLoadingStatsRow extends StatelessWidget {
  const _WeatherLoadingStatsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: _WeatherLoadingStatTile()),
        SizedBox(width: 12),
        Expanded(child: _WeatherLoadingStatTile()),
        SizedBox(width: 12),
        Expanded(child: _WeatherLoadingStatTile()),
      ],
    );
  }
}

class _WeatherLoadingStatTile extends StatelessWidget {
  const _WeatherLoadingStatTile();

  @override
  Widget build(BuildContext context) {
    return WeatherGlassPanel(
      radius: 20,
      padding: const EdgeInsets.all(14),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WeatherShimmerBox(width: 20, height: 20, radius: 10),
          SizedBox(height: 12),
          WeatherShimmerBox(width: 64, height: 16, radius: 10),
          SizedBox(height: 8),
          WeatherShimmerBox(width: 80, height: 12, radius: 8),
          SizedBox(height: 10),
          WeatherShimmerBox(width: double.infinity, height: 6, radius: 999),
        ],
      ),
    );
  }
}

class _WeatherLoadingForecastCard extends StatelessWidget {
  const _WeatherLoadingForecastCard();

  @override
  Widget build(BuildContext context) {
    return WeatherGlassPanel(
      child: const Column(
        children: [
          _WeatherLoadingForecastRow(),
          SizedBox(height: 14),
          _WeatherLoadingForecastRow(),
          SizedBox(height: 14),
          _WeatherLoadingForecastRow(),
        ],
      ),
    );
  }
}

class _WeatherLoadingForecastRow extends StatelessWidget {
  const _WeatherLoadingForecastRow();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        WeatherShimmerBox(width: 58, height: 18, radius: 10),
        SizedBox(width: 12),
        WeatherShimmerBox(width: 32, height: 32, radius: 12),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WeatherShimmerBox(width: double.infinity, height: 14, radius: 10),
              SizedBox(height: 8),
              WeatherShimmerBox(width: 120, height: 12, radius: 8),
            ],
          ),
        ),
        SizedBox(width: 12),
        WeatherShimmerBox(width: 44, height: 18, radius: 10),
      ],
    );
  }
}
