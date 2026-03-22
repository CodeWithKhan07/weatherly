import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/core/theme/app_theme.dart';

class GlassNavBar extends StatelessWidget {
  const GlassNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    NavItem(assetIcon: 'assets/icons/partly_cloudy_day.svg', label: 'Current'),
    NavItem(assetIcon: 'assets/icons/rain_light.svg', label: 'Hourly'),
    NavItem(assetIcon: 'assets/icons/clear_day.svg', label: 'Weekly'),
    NavItem(icon: Icons.tune_rounded, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final navColor = isDark
        ? Color.alphaBlend(const Color(0xCC17314B), colors.surface)
        : Color.alphaBlend(palette.glassStrong, colors.surface);

    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, bottom: bottomPadding + 16),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: navColor,
          borderRadius: BorderRadius.circular(36),
          border: Border.all(
            color: isDark
                ? palette.glassBorder.withValues(alpha: 0.72)
                : palette.glassBorder,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? palette.glassShadow.withValues(alpha: 0.22)
                  : palette.glassShadow,
              blurRadius: isDark ? 10 : 18,
              offset: Offset(0, isDark ? 4 : 8),
            ),
          ],
        ),
        child: SizedBox(
          height: 76,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              _items.length,
              (index) => _NavButton(
                item: _items[index],
                isActive: currentIndex == index,
                onTap: () => onTap(index),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.isActive,
    required this.onTap,
  });

  final NavItem item;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final activeColor = colors.onSurface;
    final inactiveColor = palette.navInactive;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? palette.glassStrong : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 220),
              scale: isActive ? 1.06 : 1,
              child: item.assetIcon != null
                  ? SvgPicture.asset(
                      item.assetIcon!,
                      width: 24,
                      height: 24,
                      colorFilter: ColorFilter.mode(
                        isActive ? activeColor : inactiveColor,
                        BlendMode.srcIn,
                      ),
                    )
                  : Icon(
                      item.icon,
                      size: 24,
                      color: isActive ? activeColor : inactiveColor,
                    ),
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: isActive ? activeColor : inactiveColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NavItem {
  const NavItem({this.assetIcon, this.icon, required this.label})
    : assert(assetIcon != null || icon != null);

  final String? assetIcon;
  final IconData? icon;
  final String label;
}

class BottomNavPage extends StatefulWidget {
  const BottomNavPage({
    super.key,
    required this.child,
    required this.index,
    required this.currentIndexNotifier,
  });

  final Widget child;
  final int index;
  final ValueNotifier<int> currentIndexNotifier;

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage>
    with AutomaticKeepAliveClientMixin<BottomNavPage> {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ValueListenableBuilder<int>(
      valueListenable: widget.currentIndexNotifier,
      child: RepaintBoundary(child: widget.child),
      builder: (context, currentIndex, child) {
        return TickerMode(enabled: widget.index == currentIndex, child: child!);
      },
    );
  }
}
