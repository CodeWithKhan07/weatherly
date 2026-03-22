import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weatherly/common/widgets/weatherly_animated_background.dart';
import 'package:weatherly/core/constants/app_constants.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/location/domain/entity/location_entity.dart';
import 'package:weatherly/features/location/presentation/bloc/location_bloc.dart';
import 'package:weatherly/features/location/presentation/bloc/location_state.dart';

class LocationScreenBackground extends StatelessWidget {
  const LocationScreenBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WeatherlyAnimatedBackground(child: SafeArea(child: child)),
    );
  }
}

class LocationScreenHeader extends StatelessWidget {
  const LocationScreenHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: palette.mutedText),
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.color,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? palette.glass,
        borderRadius: BorderRadius.circular(borderRadius ?? 20),
        border: Border.all(color: palette.glassBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: palette.glassShadow,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 48,
    this.iconColor,
    this.borderRadius = 16,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? iconColor;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(
        borderRadius: borderRadius,
        child: SizedBox(
          width: size,
          height: size,
          child: Center(
            child: Icon(icon, color: iconColor ?? colors.primary, size: 22),
          ),
        ),
      ),
    );
  }
}

enum LocationTileAction { markActive, edit, delete }

class LocationTile extends StatelessWidget {
  const LocationTile({
    super.key,
    required this.location,
    required this.onTap,
    this.isActive = false,
    this.onMenuSelected,
  });

  final LocationEntity location;
  final VoidCallback onTap;
  final bool isActive;
  final ValueChanged<LocationTileAction>? onMenuSelected;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final colors = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(
        color: isActive ? palette.glassStrong : palette.glass,
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            GlassContainer(
              borderRadius: 12,
              padding: const EdgeInsets.all(8),
              child: SvgPicture.asset(
                '${AppConstants.iconsPath}clear_day.svg',
                width: 28,
                height: 28,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    location.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (location.region != null || location.country != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      [
                        location.region,
                        location.country,
                      ].whereType<String>().join(', '),
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
                    ),
                  ],
                ],
              ),
            ),
            if (isActive) _ActiveBadge(color: colors.primary),
            if (onMenuSelected != null)
              PopupMenuButton<LocationTileAction>(
                icon: Icon(
                  Icons.more_vert_rounded,
                  color: palette.navInactive,
                  size: 20,
                ),
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                onSelected: onMenuSelected,
                itemBuilder: (_) => [
                  if (!isActive)
                    const PopupMenuItem(
                      value: LocationTileAction.markActive,
                      child: _MenuRow(
                        icon: Icons.check_circle_outline_rounded,
                        label: 'Mark as Active',
                      ),
                    ),
                  const PopupMenuItem(
                    value: LocationTileAction.edit,
                    child: _MenuRow(icon: Icons.edit_rounded, label: 'Edit'),
                  ),
                  const PopupMenuItem(
                    value: LocationTileAction.delete,
                    child: _MenuRow(
                      icon: Icons.delete_outline_rounded,
                      label: 'Delete',
                      isDestructive: true,
                    ),
                  ),
                ],
              )
            else
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: palette.navInactive,
              ),
          ],
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    this.isDestructive = false,
  });

  final IconData icon;
  final String label;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = isDestructive ? colors.error : colors.onSurface;

    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 10),
        Text(label, style: TextStyle(color: color, fontSize: 14)),
      ],
    );
  }
}

class _ActiveBadge extends StatelessWidget {
  const _ActiveBadge({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Active',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class LocationSearchBar extends StatelessWidget {
  const LocationSearchBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onGpsTapped,
    required this.onConfirm,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onGpsTapped;
  final ValueChanged<LocationEntity> onConfirm;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: GlassContainer(
              padding: EdgeInsets.zero,
              borderRadius: 20,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  onChanged: onChanged,
                  style: Theme.of(context).textTheme.bodyLarge,
                  decoration: InputDecoration(
                    hintText: 'Search city...',
                    hintStyle: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: palette.navInactive),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: palette.navInactive,
                      size: 22,
                    ),
                    suffixIcon: ValueListenableBuilder<TextEditingValue>(
                      valueListenable: controller,
                      builder: (_, value, _) => value.text.isEmpty
                          ? const SizedBox.shrink()
                          : GestureDetector(
                              onTap: () {
                                controller.clear();
                                onChanged('');
                              },
                              child: Icon(
                                Icons.cancel_rounded,
                                color: palette.navInactive,
                                size: 20,
                              ),
                            ),
                    ),
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          BlocBuilder<LocationBloc, LocationState>(
            builder: (context, state) {
              if (state is LocationGpsLoading) {
                return GlassContainer(
                  borderRadius: 18,
                  child: SizedBox(
                    width: 56,
                    height: 56,
                    child: Center(
                      child: SizedBox(
                        width: 22,
                        height: 22,
                        child: SpinKitRipple(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                );
              }
              if (state is LocationGpsResolved) {
                return GlassIconButton(
                  icon: Icons.check_rounded,
                  onTap: () => onConfirm(state.location),
                  size: 56,
                  borderRadius: 18,
                  iconColor: Theme.of(context).colorScheme.secondary,
                );
              }
              return GlassIconButton(
                icon: Icons.my_location_rounded,
                onTap: onGpsTapped,
                size: 56,
                borderRadius: 18,
              );
            },
          ),
        ],
      ),
    );
  }
}

class LocationSearchResults extends StatelessWidget {
  const LocationSearchResults({super.key, required this.onSelected});

  final ValueChanged<LocationEntity> onSelected;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationBloc, LocationState>(
      builder: (context, state) => switch (state) {
        LocationSearchLoading() => const LocationSearchLoadingView(),
        LocationGpsLoading() => const LocationGpsLoadingView(),
        LocationGpsResolved() => const LocationIdleView(),
        LocationSearchSuccess(:final results) => ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          itemCount: results.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (_, i) => LocationTile(
            location: results[i],
            onTap: () => onSelected(results[i]),
          ),
        ),
        LocationSearchEmpty() => const LocationEmptyView(),
        LocationSearchFailure(:final message) => LocationErrorView(
          message: message,
        ),
        LocationGpsFailure(:final message) => LocationErrorView(
          message: message,
        ),
        LocationFailure(:final message) => LocationErrorView(message: message),
        _ => const LocationIdleView(),
      },
    );
  }
}

class LocationIdleView extends StatelessWidget {
  const LocationIdleView({super.key});

  @override
  Widget build(BuildContext context) {
    return const _CenteredStateView(
      asset: 'clear_day.svg',
      assetSize: 80,
      message: 'Search for a city above',
    );
  }
}

class LocationSearchLoadingView extends StatelessWidget {
  const LocationSearchLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SpinKitThreeBounce(
        color: Theme.of(context).colorScheme.primary,
        size: 28,
      ),
    );
  }
}

class LocationGpsLoadingView extends StatelessWidget {
  const LocationGpsLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SpinKitRipple(color: Theme.of(context).colorScheme.primary, size: 64),
          const SizedBox(height: 16),
          Text(
            'Detecting your location...',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: palette.mutedText),
          ),
        ],
      ),
    );
  }
}

class LocationEmptyView extends StatelessWidget {
  const LocationEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const _CenteredStateView(
      asset: 'fog.svg',
      title: 'No cities found',
      message: 'Try a different search term',
    );
  }
}

class LocationErrorView extends StatelessWidget {
  const LocationErrorView({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return _CenteredStateView(asset: 'not_available.svg', message: message);
  }
}

class LocationEmptyStateView extends StatelessWidget {
  const LocationEmptyStateView({super.key, required this.onAddTapped});

  final VoidCallback onAddTapped;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            '${AppConstants.iconsPath}not_available.svg',
            width: 80,
            height: 80,
          ),
          const SizedBox(height: 20),
          Text(
            'No saved locations',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Add a city to get started',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: palette.mutedText),
          ),
          const SizedBox(height: 32),
          GlassIconButton(
            icon: Icons.add_location_alt_rounded,
            onTap: onAddTapped,
            size: 52,
          ),
        ],
      ),
    );
  }
}

class _CenteredStateView extends StatelessWidget {
  const _CenteredStateView({
    required this.asset,
    this.assetSize = 72,
    this.title,
    required this.message,
  });

  final String asset;
  final double assetSize;
  final String? title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              '${AppConstants.iconsPath}$asset',
              width: assetSize,
              height: assetSize,
            ),
            const SizedBox(height: 16),
            if (title != null) ...[
              Text(title!, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
            ],
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: palette.mutedText),
            ),
          ],
        ),
      ),
    );
  }
}
