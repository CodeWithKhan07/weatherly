import 'package:flutter/material.dart';

class WeatherFloatingIcon extends StatefulWidget {
  const WeatherFloatingIcon({
    super.key,
    required this.child,
    this.amplitude = 4,
    this.duration = const Duration(milliseconds: 2600),
  });

  final Widget child;
  final double amplitude;
  final Duration duration;

  @override
  State<WeatherFloatingIcon> createState() => _WeatherFloatingIconState();
}

class _WeatherFloatingIconState extends State<WeatherFloatingIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _floatAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
    _floatAnim = Tween<double>(
      begin: -widget.amplitude,
      end: widget.amplitude,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _floatAnim,
      child: widget.child,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _floatAnim.value),
        child: child,
      ),
    );
  }
}
