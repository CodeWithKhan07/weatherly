import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_theme.dart';

class WeatherAnimatedMeter extends StatelessWidget {
  const WeatherAnimatedMeter({
    super.key,
    required this.value,
    this.height = 6,
    this.color,
    this.backgroundColor,
  });

  final double value;
  final double height;
  final Color? color;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final colors = Theme.of(context).colorScheme;
    final clamped = value.clamp(0.0, 1.0);

    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: Container(
        height: height,
        color: backgroundColor ?? palette.glassStrong,
        alignment: Alignment.centerLeft,
        child: TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutCubic,
          tween: Tween<double>(begin: 0, end: clamped),
          builder: (_, v, _) => FractionallySizedBox(
            widthFactor: v,
            heightFactor: 1.0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                gradient: LinearGradient(
                  colors: [
                    color ?? colors.secondary,
                    (color ?? colors.primary).withValues(alpha: 0.92),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
