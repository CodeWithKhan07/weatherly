import 'package:flutter/material.dart';
import 'package:weatherly/core/dependency_injection/dependency_injection.dart';
import 'package:weatherly/core/notifications/notification_controller.dart';
import 'package:weatherly/core/notifications/notification_service.dart';
import 'package:weatherly/core/routes/app_routes.dart';
import 'package:weatherly/core/storage/hive_service.dart';
import 'package:weatherly/core/theme/app_theme.dart';
import 'package:weatherly/features/settings/controller/app_settings_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  await DependencyInjection.init();
  await sl<NotificationService>().init();
  await sl<NotificationService>().requestPermission();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    NotificationController.initializeListeners();
  }

  @override
  Widget build(BuildContext context) {
    final settingsController = sl<AppSettingsController>();

    return AnimatedBuilder(
      animation: settingsController,
      builder: (context, _) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: settingsController.themeMode,
      ),
    );
  }
}
