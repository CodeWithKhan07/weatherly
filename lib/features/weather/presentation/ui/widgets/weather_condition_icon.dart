import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_condition.dart';

class WeatherConditionIcon extends StatefulWidget {
  const WeatherConditionIcon({
    super.key,
    required this.assetName,
    required this.weatherCode,
    this.width = 44,
    this.height = 44,
    this.animate = true,
  });

  final String assetName;
  final int weatherCode;
  final double width;
  final double height;
  final bool animate;

  @override
  State<WeatherConditionIcon> createState() => _WeatherConditionIconState();
}

class _WeatherConditionIconState extends State<WeatherConditionIcon>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _opacityController;

  WeatherIconMotion get _motion => weatherIconMotionFor(widget.weatherCode);

  late Animation<double> _dy;
  late Animation<double> _rotation;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: _durationFor(_motion),
    );
    _opacityController = AnimationController(
      vsync: this,
      duration: _durationFor(_motion),
    );
    _buildAnimations();
    _startAnimations();
  }

  @override
  void didUpdateWidget(covariant WeatherConditionIcon old) {
    super.didUpdateWidget(old);
    if (old.weatherCode != widget.weatherCode) {
      _controller.duration = _durationFor(_motion);
      _opacityController.duration = _durationFor(_motion);
      _buildAnimations();
      _startAnimations();
    }
  }

  void _buildAnimations() {
    final m = _motion;
    final sinCurve = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _dy = m == WeatherIconMotion.float
        ? Tween<double>(begin: -5, end: 5).animate(sinCurve)
        : m == WeatherIconMotion.rain
        ? Tween<double>(begin: -2, end: 6).animate(sinCurve)
        : Tween<double>(begin: 0, end: 1).animate(_controller);

    _rotation =
        m == WeatherIconMotion.drizzle ||
            m == WeatherIconMotion.rain ||
            m == WeatherIconMotion.storm
        ? Tween<double>(begin: -0.07, end: 0.07).animate(sinCurve)
        : const AlwaysStoppedAnimation(0);

    _scale = m == WeatherIconMotion.float
        ? Tween<double>(begin: 0.98, end: 1.03).animate(sinCurve)
        : m == WeatherIconMotion.storm
        ? Tween<double>(begin: 0.97, end: 1.04).animate(sinCurve)
        : const AlwaysStoppedAnimation(1);

    _opacity = m == WeatherIconMotion.haze
        ? Tween<double>(begin: 0.78, end: 1.0).animate(
            CurvedAnimation(
              parent: _opacityController,
              curve: Curves.easeInOut,
            ),
          )
        : const AlwaysStoppedAnimation(1);
  }

  void _startAnimations() {
    final isFloat =
        _motion == WeatherIconMotion.float || _motion == WeatherIconMotion.rain;
    _controller
      ..reset()
      ..repeat(reverse: isFloat);

    if (_motion == WeatherIconMotion.haze) {
      _opacityController
        ..reset()
        ..repeat(reverse: true);
    } else {
      _opacityController.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _opacityController.dispose();
    super.dispose();
  }

  Duration _durationFor(WeatherIconMotion motion) => switch (motion) {
    WeatherIconMotion.storm => const Duration(milliseconds: 1300),
    WeatherIconMotion.rain => const Duration(milliseconds: 1800),
    WeatherIconMotion.drizzle => const Duration(milliseconds: 2200),
    WeatherIconMotion.snow => const Duration(milliseconds: 3200),
    WeatherIconMotion.haze => const Duration(milliseconds: 3600),
    WeatherIconMotion.sway => const Duration(milliseconds: 3600),
    WeatherIconMotion.float => const Duration(milliseconds: 2800),
  };

  @override
  Widget build(BuildContext context) {
    final svg = RepaintBoundary(
      child: SvgPicture.asset(
        '${AppConstants.iconsPath}${widget.assetName}',
        width: widget.width,
        height: widget.height,
      ),
    );

    if (!widget.animate) return svg;

    final m = _motion;

    Widget result = FadeTransition(
      opacity: _opacity,
      child: AnimatedBuilder(
        animation: _controller,
        child: svg,
        builder: (_, child) {
          final v = _controller.value;
          final double dx;
          final double dy;

          switch (m) {
            case WeatherIconMotion.sway:
              dx = math.sin(v * math.pi * 2) * 6;
              dy = math.cos(v * math.pi * 2) * 2;
            case WeatherIconMotion.haze:
              dx = math.sin(v * math.pi * 2) * 5;
              dy = 0;
            case WeatherIconMotion.snow:
              dx = math.sin(v * math.pi * 2) * 8;
              dy = math.cos(v * math.pi * 2) * 4;
            case WeatherIconMotion.storm:
              dx = math.sin(v * math.pi * 8) * 2.5;
              dy = math.cos(v * math.pi * 10) * 2;
            default:
              dx = 0;
              dy = _dy.value;
          }

          return Transform(
            transform: Matrix4.identity()
              ..translate(dx, dy)
              ..rotateZ(_rotation.value)
              ..scale(_scale.value, _scale.value),
            alignment: Alignment.center,
            child: child,
          );
        },
      ),
    );

    return result;
  }
}
