import 'package:convertiq/core/database/hive_service.dart';
import 'package:convertiq/core/services/ad_service.dart';
import 'package:convertiq/core/services/notification_service.dart';
import 'package:convertiq/core/services/rate_alert_service.dart';
import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/services/crashlytics_service.dart';
import 'package:convertiq/core/services/premium_service.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';
import 'package:convertiq/firebase_options.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Bootstraps Firebase, Crashlytics, Analytics, Ads, and Premium services.
abstract final class AppBootstrap {
  static const _tag = 'AppBootstrap';

  static Future<void> initializeServices() async {
    await _initializeFirebase();
    await _registerServices();
    await _initializeAds();
  }

  static Future<void> _initializeFirebase() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      final crashlytics = CrashlyticsService(FirebaseCrashlytics.instance);
      await crashlytics.initialize();
      Get.put<CrashlyticsService>(crashlytics, permanent: true);

      AppLogger.info('Firebase initialized', tag: _tag);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Firebase initialization skipped or failed',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  static Future<void> _registerServices() async {
    if (!Get.isRegistered<NotificationService>()) {
      await initNotificationService();
    }

    if (!Get.isRegistered<AnalyticsService>()) {
      Get.put<AnalyticsService>(
        AnalyticsService(FirebaseAnalytics.instance),
        permanent: true,
      );
    }

    if (!Get.isRegistered<PremiumService>()) {
      await Get.putAsync<PremiumService>(
        () async => PremiumService(Get.find<HiveService>()).init(),
        permanent: true,
      );
    }

    if (!Get.isRegistered<RateAlertService>()) {
      await Get.putAsync<RateAlertService>(
        () async => RateAlertService(
          Get.find<UserPreferencesRepository>(),
          Get.find<CurrencyRepository>(),
          Get.find<NotificationService>(),
        ).init(),
        permanent: true,
      );
    }
  }

  static Future<void> _initializeAds() async {
    if (kIsWeb) return;

    try {
      if (!Get.isRegistered<AdService>()) {
        await Get.putAsync<AdService>(
          () async => AdService(Get.find<AnalyticsService>()).init(),
          permanent: true,
        );
      }
    } catch (error, stackTrace) {
      AppLogger.error(
        'AdMob initialization failed',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
