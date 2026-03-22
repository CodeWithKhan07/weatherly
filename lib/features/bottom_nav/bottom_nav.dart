import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:weatherly/common/widgets/weatherly_animated_background.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/routes/app_routes.dart';
import 'package:weatherly/features/bottom_nav/helpers/bottom_nav_helper.dart';
import 'package:weatherly/features/bottom_nav/widgets/glass_nav_bar.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/settings/presentation/ui/settings_tab.dart';
import 'package:weatherly/features/weather/presentation/bloc/weather_bloc.dart';
import 'package:weatherly/features/weather/presentation/bloc/weather_event.dart';
import 'package:weatherly/features/weather/presentation/bloc/weather_state.dart';
import 'package:weatherly/features/weather/presentation/ui/current_weather_tab.dart';
import 'package:weatherly/features/weather/presentation/ui/hourly_weather_tab.dart';
import 'package:weatherly/features/weather/presentation/ui/weekly_weather_tab.dart';

class BottomNavScreen extends StatelessWidget {
  const BottomNavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<WeatherBloc>()..add(const WeatherStarted()),
      child: const _BottomNavView(),
    );
  }
}

class _BottomNavView extends StatefulWidget {
  const _BottomNavView();

  @override
  State<_BottomNavView> createState() => _BottomNavViewState();
}

class _BottomNavViewState extends State<_BottomNavView>
    with WidgetsBindingObserver {
  final ValueNotifier<int> _currentIndex = ValueNotifier(0);
  late final AppSettingsController _settings;
  late final PageController _pageController;
  late final BottomNavHelper _helper;
  final ValueNotifier<List<LocationEntity>> _locationsNotifier = ValueNotifier(
    [],
  );

  @override
  void initState() {
    super.initState();
    _settings = GetIt.I<AppSettingsController>();
    _pageController = PageController();
    _helper = BottomNavHelper();
    _locationsNotifier.value = _helper.loadLocations();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _currentIndex.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      _silentRefresh();
    }
  }

  void _openLocations() => _handleOpenLocations();

  Future<void> _handleOpenLocations() async {
    await context.push(RouteNames.savedLocations);
    if (!mounted) return;
    _locationsNotifier.value = _helper.loadLocations();
    _silentRefresh();
  }

  void _switchLocation(LocationEntity l) => _handleSwitchLocation(l);

  Future<void> _handleSwitchLocation(LocationEntity location) async {
    await _helper.switchActiveLocation(location);
    if (!mounted) return;
    _locationsNotifier.value = _helper.loadLocations();
    await _refreshWeather();
  }

  void _silentRefresh() {
    context.read<WeatherBloc>().add(
      const WeatherLoadRequested(forceRefresh: true, showLoader: false),
    );
  }

  Future<void> _refreshWeather() async {
    final bloc = context.read<WeatherBloc>();
    bloc.add(const WeatherLoadRequested(forceRefresh: true, showLoader: false));

    await bloc.stream.firstWhere(
      (state) =>
          state is WeatherFailure ||
          state is WeatherNoActiveLocation ||
          (state is WeatherLoaded && !state.isRefreshing),
    );
  }

  void _handleNavTap(int index) {
    if (_currentIndex.value == index) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: AppConstants.pageTransitionMs),
      curve: Curves.easeOutCubic,
    );
  }

  WeatherlyBackgroundScene _backgroundSceneFor(WeatherState state) {
    final weatherCode = state is WeatherLoaded
        ? state.weather.current.weatherCode
        : null;
    return _helper.sceneForTab(
      tabIndex: _currentIndex.value,
      weatherCode: weatherCode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _settings,
      builder: (context, _) {
        return ValueListenableBuilder<List<LocationEntity>>(
          valueListenable: _locationsNotifier,
          builder: (context, locations, _) {
            return BlocBuilder<WeatherBloc, WeatherState>(
              builder: (context, state) {
                final screens = [
                  CurrentWeatherTab(
                    state: state,
                    settings: _settings,
                    locations: locations,
                    onManageLocations: _openLocations,
                    onLocationSelected: _switchLocation,
                    onRefresh: _refreshWeather,
                  ),
                  HourlyWeatherTab(
                    state: state,
                    settings: _settings,
                    locations: locations,
                    onManageLocations: _openLocations,
                    onLocationSelected: _switchLocation,
                    onRefresh: _refreshWeather,
                  ),
                  WeeklyWeatherTab(
                    state: state,
                    settings: _settings,
                    locations: locations,
                    onManageLocations: _openLocations,
                    onLocationSelected: _switchLocation,
                    onRefresh: _refreshWeather,
                  ),
                  SettingsTab(settings: _settings),
                ];

                return ValueListenableBuilder<int>(
                  valueListenable: _currentIndex,
                  child: PageView(
                    controller: _pageController,
                    allowImplicitScrolling: true,
                    physics: const PageScrollPhysics(),
                    onPageChanged: (index) {
                      _currentIndex.value = index;
                    },
                    children: List.generate(
                      screens.length,
                      (index) => BottomNavPage(
                        key: PageStorageKey('bottom-page-$index'),
                        index: index,
                        currentIndexNotifier: _currentIndex,
                        child: screens[index],
                      ),
                    ),
                  ),
                  builder: (context, currentIdx, pageView) {
                    return WeatherlyAnimatedBackground(
                      scene: _backgroundSceneFor(state),
                      child: Scaffold(
                        backgroundColor: Colors.transparent,
                        extendBody: true,
                        body: pageView!,
                        bottomNavigationBar: GlassNavBar(
                          currentIndex: currentIdx,
                          onTap: _handleNavTap,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
