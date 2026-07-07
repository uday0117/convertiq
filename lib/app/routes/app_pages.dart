import 'package:convertiq/app/routes/app_routes.dart';
import 'package:convertiq/features/currency/bindings/currency_binding.dart';
import 'package:convertiq/features/currency/views/currency_view.dart';
import 'package:convertiq/features/historical_rates/bindings/historical_rates_binding.dart';
import 'package:convertiq/features/historical_rates/views/historical_rates_view.dart';
import 'package:convertiq/features/settings/bindings/app_information_binding.dart';
import 'package:convertiq/features/settings/bindings/settings_binding.dart';
import 'package:convertiq/features/settings/views/about_view.dart';
import 'package:convertiq/features/settings/views/app_information_view.dart';
import 'package:convertiq/features/settings/views/legal_document_view.dart';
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
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.privacyPolicy,
      page: () => const PrivacyPolicyView(),
    ),
    GetPage(
      name: AppRoutes.termsOfService,
      page: () => const TermsOfServiceView(),
    ),
    GetPage(
      name: AppRoutes.about,
      page: () => const AboutView(),
    ),
    GetPage(
      name: AppRoutes.appInformation,
      page: () => const AppInformationView(),
      binding: AppInformationBinding(),
    ),
  ];
}
