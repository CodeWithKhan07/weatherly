import 'package:flutter/material.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_glass_panel.dart';

class WeatherGlassIconButton extends StatelessWidget {
  const WeatherGlassIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.trailing,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: WeatherGlassPanel(
        padding: EdgeInsets.zero,
        radius: 18,
        child: SizedBox(
          width: 52,
          height: 52,
          child: Center(
            child:
                trailing ??
                Icon(
                  icon,
                  color: iconColor ?? Theme.of(context).colorScheme.primary,
                  size: 22,
                ),
          ),
        ),
      ),
    );
  }
}
