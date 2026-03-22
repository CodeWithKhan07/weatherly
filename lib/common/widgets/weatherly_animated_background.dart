import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/constants/app_dimens.dart';
import 'package:weatherly/core/theme/app_theme.dart';

enum WeatherlyBackgroundScene {
  ambient,
  clear,
  cloudy,
  fog,
  drizzle,
  rain,
  snow,
  storm,
}

class WeatherlyAnimatedBackground extends StatefulWidget {
  const WeatherlyAnimatedBackground({
    super.key,
    required this.child,
    this.scene = WeatherlyBackgroundScene.ambient,
  });

  final Widget child;
  final WeatherlyBackgroundScene scene;

  @override
  State<WeatherlyAnimatedBackground> createState() =>
      _WeatherlyAnimatedBackgroundState();
}

class _WeatherlyAnimatedBackgroundState
    extends State<WeatherlyAnimatedBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _durationFor(widget.scene),
    )..repeat();
  }

  @override
  void didUpdateWidget(covariant WeatherlyAnimatedBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scene != widget.scene) {
      _controller
        ..duration = _durationFor(widget.scene)
        ..reset()
        ..repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Duration _durationFor(WeatherlyBackgroundScene scene) {
    switch (scene) {
      case WeatherlyBackgroundScene.storm:
        return const Duration(seconds: AppConstants.bgDurationStorm);
      case WeatherlyBackgroundScene.rain:
      case WeatherlyBackgroundScene.drizzle:
        return const Duration(seconds: AppConstants.bgDurationRain);
      case WeatherlyBackgroundScene.snow:
        return const Duration(seconds: AppConstants.bgDurationSnow);
      case WeatherlyBackgroundScene.fog:
      case WeatherlyBackgroundScene.cloudy:
        return const Duration(seconds: AppConstants.bgDurationCloudy);
      case WeatherlyBackgroundScene.clear:
      case WeatherlyBackgroundScene.ambient:
        return const Duration(seconds: AppConstants.bgDurationCalm);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: palette.backgroundGradient),
        child: ClipRect(
          child: CustomPaint(
            painter: _WeatherlyScenePainter(
              repaint: _controller,
              progress: _controller,
              scene: widget.scene,
              palette: palette,
            ),
            child: RepaintBoundary(child: widget.child),
          ),
        ),
      ),
    );
  }
}

class _WeatherlyScenePainter extends CustomPainter {
  _WeatherlyScenePainter({
    required Listenable repaint,
    required this.progress,
    required this.scene,
    required this.palette,
  }) : super(repaint: repaint);

  final Animation<double> progress;
  final WeatherlyBackgroundScene scene;
  final WeatherlyPalette palette;

  @override
  void paint(Canvas canvas, Size size) {
    final value = progress.value;
    final orbit = Curves.easeInOutSine.transform(value);

    _paintBaseOrbs(canvas, size, orbit);

    switch (scene) {
      case WeatherlyBackgroundScene.ambient:
        break;
      case WeatherlyBackgroundScene.clear:
        _paintClearScene(canvas, size, value);
      case WeatherlyBackgroundScene.cloudy:
        _paintCloudyScene(canvas, size, value);
      case WeatherlyBackgroundScene.fog:
        _paintFogScene(canvas, size, value);
      case WeatherlyBackgroundScene.drizzle:
        _paintRain(
          canvas,
          size: size,
          value: value,
          count: AppConstants.drizzleDropCount,
          length: AppConstants.drizzleDropLength,
        );
      case WeatherlyBackgroundScene.rain:
        _paintRain(
          canvas,
          size: size,
          value: value,
          count: AppConstants.rainDropCount,
          length: AppConstants.rainDropLength,
        );
      case WeatherlyBackgroundScene.snow:
        _paintSnow(canvas, size: size, value: value);
      case WeatherlyBackgroundScene.storm:
        _paintStormScene(canvas, size, value);
    }
  }

  void _paintBaseOrbs(Canvas canvas, Size size, double orbit) {
    _paintOrb(
      canvas,
      center: Offset(
        size.width -
            AppConstants.orbOneOffsetX +
            orbit * AppConstants.orbOneAmplitudeX,
        AppConstants.orbOneOffsetY + orbit * AppConstants.orbOneAmplitudeY,
      ),
      radius: AppConstants.orbOneRadius,
      color: palette.orbOne,
    );
    _paintOrb(
      canvas,
      center: Offset(
        AppConstants.orbTwoOffsetX + orbit * AppConstants.orbTwoAmplitudeX,
        size.height -
            AppConstants.orbTwoOffsetY +
            (1 - orbit) * AppConstants.orbTwoAmplitudeY,
      ),
      radius: AppConstants.orbTwoRadius,
      color: palette.orbTwo,
    );
  }

  void _paintClearScene(Canvas canvas, Size size, double value) {
    _paintOrb(
      canvas,
      center: Offset(
        size.width - AppConstants.clearOrbX,
        AppConstants.clearOrbY +
            math.sin(value * math.pi * 2) * AppConstants.clearOrbSway,
      ),
      radius: AppConstants.clearOrbRadius,
      color: palette.orbOne.withValues(alpha: AppConstants.orbAlpha),
    );
  }

  void _paintCloudyScene(Canvas canvas, Size size, double value) {
    _paintCloudBand(
      canvas,
      size: size,
      top: AppConstants.cloudBandOneTop,
      widthFactor: AppConstants.cloudBandOneWidthFactor,
      height: AppConstants.cloudBandOneHeight,
      phase: value,
    );
    _paintCloudBand(
      canvas,
      size: size,
      top: AppConstants.cloudBandTwoTop,
      widthFactor: AppConstants.cloudBandTwoWidthFactor,
      height: AppConstants.cloudBandTwoHeight,
      phase: value + AppConstants.cloudBandTwoPhaseOffset,
    );
  }

  void _paintFogScene(Canvas canvas, Size size, double value) {
    _paintFogBand(
      canvas,
      size: size,
      top: AppConstants.fogBandOneTop,
      phase: value,
    );
    _paintFogBand(
      canvas,
      size: size,
      top: AppConstants.fogBandTwoTop,
      phase: value + AppConstants.fogBandTwoPhaseOffset,
    );
  }

  void _paintStormScene(Canvas canvas, Size size, double value) {
    _paintRain(
      canvas,
      size: size,
      value: value,
      count: AppConstants.stormDropCount,
      length: AppConstants.stormDropLength,
    );
    _paintCloudBand(
      canvas,
      size: size,
      top: AppConstants.stormCloudTop,
      widthFactor: AppConstants.stormCloudWidthFactor,
      height: AppConstants.stormCloudHeight,
      phase: value + AppConstants.stormCloudPhaseOffset,
    );
    _paintStormFlash(canvas, size, value);
  }

  void _paintOrb(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final shader = RadialGradient(
      colors: [
        color,
        color.withValues(
          alpha: color.a * AppConstants.orbGradientMidAlphaFactor,
        ),
        Colors.transparent,
      ],
      stops: const [0.0, AppConstants.orbGradientMidStop, 1.0],
    ).createShader(rect);
    canvas.drawCircle(center, radius, Paint()..shader = shader);
  }

  void _paintCloudBand(
    Canvas canvas, {
    required Size size,
    required double top,
    required double widthFactor,
    required double height,
    required double phase,
  }) {
    final shift =
        math.sin(phase * math.pi * 2) *
        size.width *
        AppConstants.cloudSwayFactor;
    final rect = Rect.fromLTWH(
      size.width * AppConstants.cloudBandLeftMarginFactor + shift,
      top,
      size.width * widthFactor,
      height,
    );
    final rrect = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(AppDimens.radiusPill),
    );
    final shader = LinearGradient(
      colors: [
        palette.glassStrong.withValues(alpha: AppConstants.cloudGlassAlpha),
        palette.glass.withValues(alpha: AppConstants.cloudGlassEdgeAlpha),
      ],
    ).createShader(rect);
    canvas.drawRRect(rrect, Paint()..shader = shader);
  }

  void _paintFogBand(
    Canvas canvas, {
    required Size size,
    required double top,
    required double phase,
  }) {
    final shift =
        math.sin(phase * math.pi * 2) * size.width * AppConstants.fogSwayFactor;
    final rect = Rect.fromLTWH(
      -AppConstants.fogBandOverflow + shift,
      top,
      size.width + AppConstants.fogBandOverflow * 2,
      AppConstants.fogBandHeight,
    );
    final rrect = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(AppDimens.radiusPill),
    );
    final shader = LinearGradient(
      colors: [
        palette.glassStrong.withValues(alpha: AppConstants.fogGlassAlpha),
        palette.glass.withValues(alpha: AppConstants.fogGlassEdgeAlpha),
        palette.glassStrong.withValues(alpha: AppConstants.fogGlassAlpha),
      ],
    ).createShader(rect);
    canvas.drawRRect(rrect, Paint()..shader = shader);
  }

  void _paintRain(
    Canvas canvas, {
    required Size size,
    required double value,
    required int count,
    required double length,
  }) {
    final paint = Paint()
      ..color = palette.glassBorder.withValues(alpha: AppConstants.rainAlpha)
      ..strokeWidth = AppConstants.rainStrokeWidth
      ..strokeCap = StrokeCap.round;

    for (var index = 0; index < count; index++) {
      final horizontal = (index + 1) / (count + 1);
      final phase = (value + index * AppConstants.rainPhaseSeparation) % 1.0;
      final start = Offset(
        size.width *
            (AppConstants.rainSpanStart +
                horizontal * AppConstants.rainSpanWidth),
        AppConstants.rainStartY +
            phase * (size.height + AppConstants.rainOverflow),
      );
      final end = start.translate(
        -size.width * AppConstants.rainAngleFactor,
        length,
      );
      canvas.drawLine(start, end, paint);
    }
  }

  void _paintSnow(Canvas canvas, {required Size size, required double value}) {
    final paint = Paint()
      ..color = palette.glassBorder.withValues(alpha: AppConstants.snowAlpha)
      ..style = PaintingStyle.fill;

    for (var index = 0; index < AppConstants.snowflakeCount; index++) {
      final phase = (value + index * AppConstants.snowPhaseSeparation) % 1.0;
      final sway = math.sin(
        (value + index * AppConstants.snowSwayFactor) * math.pi * 2,
      );
      final center = Offset(
        size.width * AppConstants.snowStartX +
            (index * size.width * AppConstants.snowXSpacing) +
            sway * AppConstants.snowSwayAmplitude,
        AppConstants.snowStartY +
            phase * (size.height + AppConstants.snowOverflow),
      );
      canvas.drawCircle(
        center,
        AppConstants.snowBaseRadius +
            (index % AppConstants.snowRadiusVariation.toInt()).toDouble(),
        paint,
      );
    }
  }

  void _paintStormFlash(Canvas canvas, Size size, double value) {
    final pulse = math
        .sin(value * math.pi * AppConstants.stormPulseFrequency)
        .abs();
    final opacity = pulse > AppConstants.stormFlashThreshold
        ? (pulse - AppConstants.stormFlashThreshold) *
              AppConstants.stormFlashScale
        : 0.0;
    if (opacity <= 0) {
      return;
    }

    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..color = Colors.white.withValues(
          alpha: opacity.clamp(0.0, AppConstants.stormMaxAlpha).toDouble(),
        ),
    );
  }

  @override
  bool shouldRepaint(covariant _WeatherlyScenePainter oldDelegate) {
    return scene != oldDelegate.scene ||
        palette.gradientTop != oldDelegate.palette.gradientTop ||
        palette.gradientMiddle != oldDelegate.palette.gradientMiddle ||
        palette.gradientBottom != oldDelegate.palette.gradientBottom ||
        palette.glass != oldDelegate.palette.glass ||
        palette.glassStrong != oldDelegate.palette.glassStrong ||
        palette.glassBorder != oldDelegate.palette.glassBorder ||
        palette.orbOne != oldDelegate.palette.orbOne ||
        palette.orbTwo != oldDelegate.palette.orbTwo;
  }
}
