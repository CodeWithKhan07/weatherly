import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:weatherly/common/widgets/weatherly_animated_background.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/constants/app_dimens.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/splash/helpers/splash_navigation_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );

    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    _controller.forward();
    _decideNavigation();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _decideNavigation() async {
    await Future.delayed(
      const Duration(milliseconds: AppConstants.splashDelayMs),
    );
    if (!mounted) {
      return;
    }
    context.go(SplashNavigationHelper.initialRoute());
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Scaffold(
      body: WeatherlyAnimatedBackground(
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnim,
            child: ScaleTransition(
              scale: _scaleAnim,
              child: Column(
                children: [
                  const Spacer(),
                  const _AppIcon(),
                  const SizedBox(height: AppDimens.huge),
                  _AppName(mutedText: palette.mutedText),
                  const Spacer(),
                  const _Loader(),
                  const SizedBox(height: AppDimens.jumbo),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AppIcon extends StatelessWidget {
  const _AppIcon();

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Container(
      width: AppDimens.splashIconSize,
      height: AppDimens.splashIconSize,
      decoration: BoxDecoration(
        color: palette.glass,
        borderRadius: BorderRadius.circular(AppDimens.splashIconRadius),
        border: Border.all(
          color: palette.glassBorder,
          width: AppDimens.dividerWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: palette.glassShadow,
            blurRadius: AppDimens.m,
            offset: const Offset(0, AppDimens.xs),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppDimens.splashIconPadding),
      child: SvgPicture.asset(
        '${AppConstants.iconsPath}partly_cloudy_day.svg',
        fit: BoxFit.contain,
      ),
    );
  }
}

class _AppName extends StatelessWidget {
  const _AppName({required this.mutedText});

  final Color mutedText;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Weatherly',
          style: Theme.of(
            context,
          ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: AppDimens.xs + 2),
        Text(
          'Powered by Open-Meteo',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: mutedText),
        ),
      ],
    );
  }
}

class _Loader extends StatelessWidget {
  const _Loader();

  @override
  Widget build(BuildContext context) {
    return SpinKitRipple(
      color: Theme.of(context).colorScheme.primary,
      size: AppDimens.loaderSize,
    );
  }
}
