import 'package:flutter/material.dart';
import 'package:weatherly/core/theme/app_theme.dart';

class WeatherShimmer extends StatefulWidget {
  const WeatherShimmer({super.key, required this.child});

  final Widget child;

  @override
  State<WeatherShimmer> createState() => _WeatherShimmerState();
}

class _WeatherShimmerState extends State<WeatherShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor = (isDark ? palette.glassStrong : palette.glass).withValues(
      alpha: isDark ? 0.32 : 0.42,
    );
    final highlightColor = Colors.white.withValues(alpha: isDark ? 0.18 : 0.5);

    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) {
            final width = bounds.width <= 0 ? 1.0 : bounds.width;
            final shimmerStart =
                (-width * 1.5) + (width * 3 * _controller.value);

            return LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [baseColor, highlightColor, baseColor],
              stops: const [0.12, 0.45, 0.78],
            ).createShader(
              Rect.fromLTWH(shimmerStart, 0, width * 1.6, bounds.height),
            );
          },
          child: child,
        );
      },
    );
  }
}

class WeatherShimmerBox extends StatelessWidget {
  const WeatherShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 14,
  });

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.glassStrong.withValues(alpha: isDark ? 0.42 : 0.62),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: SizedBox(width: width, height: height),
    );
  }
}
