import 'package:convertiq/app/bindings/initial_binding.dart';
import 'package:convertiq/app/routes/app_pages.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/controllers/app_settings_controller.dart';
import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/theme/app_theme.dart';
import 'package:convertiq/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Root application widget configured with GetX and Material 3.
class ConvertiqApp extends StatelessWidget {
  const ConvertiqApp({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<AppSettingsController>()) {
      return _buildApp(themeMode: ThemeMode.system, locale: null);
    }

    final appSettingsController = Get.find<AppSettingsController>();

    return Obx(
      () => _buildApp(
        themeMode: appSettingsController.themeMode.value,
        locale: appSettingsController.locale.value,
      ),
    );
  }

  Widget _buildApp({required ThemeMode themeMode, Locale? locale}) {
    final navigatorObservers = <NavigatorObserver>[];
    if (Get.isRegistered<AnalyticsService>()) {
      navigatorObservers.add(Get.find<AnalyticsService>().observer);
    }

    return GetMaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      initialBinding: InitialBinding(),
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      defaultTransition: Transition.cupertino,
      transitionDuration: AppConstants.animationDuration,
      navigatorObservers: navigatorObservers,
    );
  }
}
