import 'package:flutter/material.dart';
import 'package:weatherly/core/constants/app_dimens.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/core/utils/app_utils.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/settings/presentation/ui/widgets/notification_toggle_tile.dart';
import 'package:weatherly/features/settings/presentation/ui/widgets/settings_widgets.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return AnimatedBuilder(
      animation: settings,
      builder: (context, _) {
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              toolbarHeight: 0,
              expandedHeight: AppDimens.settingsAppBarExpandedHeight,
              pinned: false,
              floating: false,
              snap: false,
              stretch: true,
              automaticallyImplyLeading: false,
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.parallax,
                background: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppDimens.pagePaddingH,
                      AppDimens.l,
                      AppDimens.pagePaddingH,
                      0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Settings',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        const SizedBox(height: AppDimens.xs),
                        Text(
                          'Customize appearance and weather units across the app.',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: palette.mutedText),
                        ),
                        const SizedBox(height: AppDimens.l),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppDimens.pagePaddingH,
                0,
                AppDimens.pagePaddingH,
                bottomInset + AppDimens.l,
              ),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  SettingsSection(
                    title: 'Appearance',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Theme mode',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppDimens.ml),
                        SegmentedButton<ThemePreference>(
                          showSelectedIcon: false,
                          segments: ThemePreference.values
                              .map(
                                (value) => ButtonSegment<ThemePreference>(
                                  value: value,
                                  label: Text(value.label),
                                ),
                              )
                              .toList(),
                          selected: {settings.themePreference},
                          onSelectionChanged: (selection) {
                            settings.setThemePreference(selection.first);
                            AppUtils.showSuccessToast(
                              'Theme set to ${selection.first.label}',
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimens.l),
                  SettingsSection(
                    title: 'Units',
                    child: Column(
                      children: [
                        UnitTile<TemperatureUnit>(
                          icon: Icons.thermostat_rounded,
                          title: 'Temperature',
                          subtitle: settings.temperatureUnit.label,
                          value: settings.temperatureUnit,
                          values: TemperatureUnit.values,
                          labelBuilder: (u) => '${u.label} (${u.symbol})',
                          onChanged: (u) async {
                            await settings.setTemperatureUnit(u);
                            AppUtils.showSuccessToast(
                              'Temperature unit set to ${u.label}',
                            );
                          },
                        ),
                        const SizedBox(height: AppDimens.m),
                        UnitTile<WindSpeedUnit>(
                          icon: Icons.air_rounded,
                          title: 'Wind speed',
                          subtitle: settings.windSpeedUnit.label,
                          value: settings.windSpeedUnit,
                          values: WindSpeedUnit.values,
                          labelBuilder: (u) => u.label,
                          onChanged: (u) async {
                            await settings.setWindSpeedUnit(u);
                            AppUtils.showSuccessToast(
                              'Wind speed unit set to ${u.label}',
                            );
                          },
                        ),
                        const SizedBox(height: AppDimens.m),
                        UnitTile<PrecipitationUnit>(
                          icon: Icons.water_drop_rounded,
                          title: 'Precipitation',
                          subtitle: settings.precipitationUnit.label,
                          value: settings.precipitationUnit,
                          values: PrecipitationUnit.values,
                          labelBuilder: (u) => '${u.label} (${u.symbol})',
                          onChanged: (u) async {
                            await settings.setPrecipitationUnit(u);
                            AppUtils.showSuccessToast(
                              'Precipitation unit set to ${u.label}',
                            );
                          },
                        ),
                        const SizedBox(height: AppDimens.m),
                        UnitTile<PressureUnit>(
                          icon: Icons.speed_rounded,
                          title: 'Pressure',
                          subtitle: settings.pressureUnit.label,
                          value: settings.pressureUnit,
                          values: PressureUnit.values,
                          labelBuilder: (u) => u.label,
                          onChanged: (u) async {
                            await settings.setPressureUnit(u);
                            AppUtils.showSuccessToast(
                              'Pressure unit set to ${u.label}',
                            );
                          },
                        ),
                        const SizedBox(height: AppDimens.m),
                        UnitTile<DistanceUnit>(
                          icon: Icons.visibility_rounded,
                          title: 'Visibility distance',
                          subtitle: settings.distanceUnit.label,
                          value: settings.distanceUnit,
                          values: DistanceUnit.values,
                          labelBuilder: (u) => u.label,
                          onChanged: (u) async {
                            await settings.setDistanceUnit(u);
                            AppUtils.showSuccessToast(
                              'Visibility unit set to ${u.label}',
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimens.l),
                  SettingsSection(
                    title: 'Notifications',
                    child: Column(
                      children: [
                        NotificationToggleTile(settings: settings),
                        if (settings.notificationsEnabled) ...[
                          const SizedBox(height: AppDimens.m),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimens.ml,
                              vertical: AppDimens.m,
                            ),
                            decoration: BoxDecoration(
                              color: palette.glassStrong,
                              borderRadius: BorderRadius.circular(
                                AppDimens.radiusXl,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.info_outline_rounded,
                                  color: Theme.of(context).colorScheme.primary,
                                  size: AppDimens.iconM,
                                ),
                                const SizedBox(width: AppDimens.m),
                                Expanded(
                                  child: Text(
                                    'You\'ll receive updates when weather conditions change and alerts for severe weather.',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(color: palette.mutedText),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimens.l),
                  SettingsPreview(settings: settings),
                  const SizedBox(height: AppDimens.l),
                  const SettingsInfoBanner(),
                  const SizedBox(height: AppDimens.massive),
                  Center(
                    child: Text(
                      'Powered by Open-Meteo \u2022 Free & Open Source',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: palette.mutedText,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ],
        );
      },
    );
  }
}
