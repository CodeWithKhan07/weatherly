import 'package:flutter/material.dart';
import 'package:weatherly/common/widgets/weatherly_animated_background.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_glass_icon_button.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_glass_panel.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_location_chip.dart';
import 'package:weatherly/features/weather/presentation/ui/widgets/weather_shimmer.dart';

class WeatherScrollScaffold extends StatelessWidget {
  const WeatherScrollScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.locationLabel,
    required this.availableLocations,
    required this.activeLocationId,
    required this.onManageLocations,
    required this.onLocationSelected,
    required this.onRefresh,
    required this.slivers,
    this.notice,
    this.onNoticeAction,
    this.noticeActionLabel = 'Reload',
    this.isRefreshing = false,
    this.scene = WeatherlyBackgroundScene.ambient,
  });

  final String title;
  final String subtitle;
  final String locationLabel;
  final List<LocationEntity> availableLocations;
  final String? activeLocationId;
  final VoidCallback onManageLocations;
  final ValueChanged<LocationEntity> onLocationSelected;
  final Future<void> Function() onRefresh;
  final List<Widget> slivers;
  final String? notice;
  final Future<void> Function()? onNoticeAction;
  final String noticeActionLabel;
  final bool isRefreshing;
  final WeatherlyBackgroundScene scene;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return SafeArea(
      bottom: false,
      child: RefreshIndicator.adaptive(
        onRefresh: onRefresh,
        color: colors.primary,
        backgroundColor: Color.alphaBlend(palette.glassStrong, colors.surface),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: ClampingScrollPhysics(),
          ),
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              toolbarHeight: 0,
              expandedHeight: 176,
              pinned: false,
              floating: false,
              snap: false,
              stretch: true,
              automaticallyImplyLeading: false,
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.parallax,
                background: _WeatherHeader(
                  title: title,
                  subtitle: subtitle,
                  locationLabel: locationLabel,
                  availableLocations: availableLocations,
                  activeLocationId: activeLocationId,
                  onManageLocations: onManageLocations,
                  onLocationSelected: onLocationSelected,
                  onRefresh: onRefresh,
                  isRefreshing: isRefreshing,
                ),
              ),
            ),
            if (notice != null)
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                sliver: SliverToBoxAdapter(
                  child: WeatherGlassPanel(
                    color: palette.warningBackground,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.wifi_off_rounded,
                          size: 18,
                          color: palette.warningText,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            notice!,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: palette.warningText),
                          ),
                        ),
                        if (onNoticeAction != null) ...[
                          const SizedBox(width: 12),
                          TextButton(
                            onPressed: () async {
                              await onNoticeAction!();
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: palette.warningText,
                              backgroundColor: palette.glassStrong.withValues(
                                alpha: 0.34,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: Text(noticeActionLabel),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ...slivers,
            const SliverToBoxAdapter(child: SizedBox(height: 112)),
          ],
        ),
      ),
    );
  }
}

class _WeatherHeader extends StatelessWidget {
  const _WeatherHeader({
    required this.title,
    required this.subtitle,
    required this.locationLabel,
    required this.availableLocations,
    required this.activeLocationId,
    required this.onManageLocations,
    required this.onLocationSelected,
    required this.onRefresh,
    required this.isRefreshing,
  });

  final String title;
  final String subtitle;
  final String locationLabel;
  final List<LocationEntity> availableLocations;
  final String? activeLocationId;
  final VoidCallback onManageLocations;
  final ValueChanged<LocationEntity> onLocationSelected;
  final Future<void> Function() onRefresh;
  final bool isRefreshing;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: 4),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: Text(
                    subtitle,
                    key: ValueKey(subtitle),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: palette.mutedText),
                  ),
                ),
                const SizedBox(height: 12),
                WeatherLocationChip(
                  label: locationLabel,
                  availableLocations: availableLocations,
                  activeLocationId: activeLocationId,
                  onTap: onManageLocations,
                  onLocationSelected: onLocationSelected,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          WeatherGlassIconButton(
            icon: Icons.refresh_rounded,
            onTap: () {
              onRefresh();
            },
            iconColor: Theme.of(context).colorScheme.secondary,
            trailing: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: isRefreshing
                  ? const SizedBox(
                      key: ValueKey('shimmer'),
                      width: 18,
                      height: 18,
                      child: WeatherShimmer(
                        child: WeatherShimmerBox(
                          width: 18,
                          height: 18,
                          radius: 999,
                        ),
                      ),
                    )
                  : Icon(
                      Icons.refresh_rounded,
                      key: const ValueKey('refresh'),
                      color: Theme.of(context).colorScheme.secondary,
                      size: 22,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
