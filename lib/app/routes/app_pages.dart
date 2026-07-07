import 'package:convertiq/app/routes/app_routes.dart';
import 'package:convertiq/features/currency/bindings/currency_binding.dart';
import 'package:convertiq/features/currency/views/currency_view.dart';
import 'package:convertiq/features/historical_rates/bindings/historical_rates_binding.dart';
import 'package:convertiq/features/historical_rates/views/historical_rates_view.dart';
import 'package:convertiq/features/rate_alerts/bindings/rate_alerts_binding.dart';
import 'package:convertiq/features/rate_alerts/views/rate_alerts_view.dart';
import 'package:convertiq/features/settings/bindings/settings_binding.dart';
import 'package:convertiq/features/settings/views/settings_view.dart';
import 'package:convertiq/features/splash/bindings/splash_binding.dart';
import 'package:convertiq/features/splash/views/splash_view.dart';
import 'package:get/get.dart';

/// Central route configuration for GetX navigation.
abstract final class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = <GetPage>[
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const CurrencyView(),
      binding: CurrencyBinding(),
    ),
    GetPage(
      name: AppRoutes.historicalRates,
      page: () => const HistoricalRatesView(),
      binding: HistoricalRatesBinding(),
    ),
    GetPage(
      name: AppRoutes.rateAlerts,
      page: () => const RateAlertsView(),
      binding: RateAlertsBinding(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
  ];
}
