import 'package:flutter/material.dart';
import 'package:weatherly/core/constants/app_dimens.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/core/utils/app_utils.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';
import 'package:weatherly/features/settings/helpers/notification_toggle_helper.dart';

class NotificationToggleTile extends StatelessWidget {
  const NotificationToggleTile({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<WeatherlyPalette>()!;
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.ml,
        vertical: AppDimens.s,
      ),
      decoration: BoxDecoration(
        color: palette.glassStrong,
        borderRadius: BorderRadius.circular(AppDimens.radiusXl),
      ),
      child: Row(
        children: [
          Icon(
            settings.notificationsEnabled
                ? Icons.notifications_active_rounded
                : Icons.notifications_off_rounded,
            color: colors.primary,
            size: AppDimens.iconM,
          ),
          const SizedBox(width: AppDimens.m),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Weather notifications',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  settings.notificationsEnabled ? 'Enabled' : 'Disabled',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: palette.mutedText),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: settings.notificationsEnabled,
            onChanged: (enabled) async {
              final toggled = await NotificationToggleHelper.toggle(
                enable: enabled,
                settings: settings,
              );
              if (toggled) {
                AppUtils.showSuccessToast(
                  enabled ? 'Notifications enabled' : 'Notifications disabled',
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
