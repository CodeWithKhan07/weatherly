import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_theme.dart';

class WeatherGlassPanel extends StatelessWidget {
  const WeatherGlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.radius = 24,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final baseColor = color ?? palette.glass;

    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: palette.glassBorder, width: 1),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.alphaBlend(
                palette.glassStrong.withValues(alpha: 0.22),
                baseColor,
              ),
              baseColor,
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: palette.glassShadow,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
