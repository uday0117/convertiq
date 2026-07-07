import 'package:convertiq/core/config/analytics_events.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

/// Thin wrapper around Firebase Analytics for typed event logging.
class AnalyticsService {
  AnalyticsService(this._analytics);

  final FirebaseAnalytics _analytics;
  static const _tag = 'AnalyticsService';

  FirebaseAnalyticsObserver get observer =>
      FirebaseAnalyticsObserver(analytics: _analytics);

  Future<void> logScreenView(String screenName) async {
    await _safeLog(() => _analytics.logScreenView(screenName: screenName));
  }

  Future<void> logCurrencyConverted({
    required String from,
    required String to,
    required double amount,
  }) async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.currencyConverted,
        parameters: {
          AnalyticsEvents.fromCurrency: from,
          AnalyticsEvents.toCurrency: to,
          AnalyticsEvents.amount: amount,
        },
      ),
    );
  }

  Future<void> logCurrenciesSwapped({
    required String from,
    required String to,
  }) async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.currenciesSwapped,
        parameters: {
          AnalyticsEvents.fromCurrency: from,
          AnalyticsEvents.toCurrency: to,
        },
      ),
    );
  }

  Future<void> logHistoricalRatesViewed({
    required String from,
    required String to,
    required String period,
  }) async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.historicalRatesViewed,
        parameters: {
          AnalyticsEvents.fromCurrency: from,
          AnalyticsEvents.toCurrency: to,
          AnalyticsEvents.period: period,
        },
      ),
    );
  }

  Future<void> logConversionShared({
    required String from,
    required String to,
  }) async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.conversionShared,
        parameters: {
          AnalyticsEvents.fromCurrency: from,
          AnalyticsEvents.toCurrency: to,
        },
      ),
    );
  }

  Future<void> logConversionCopied({
    required String from,
    required String to,
  }) async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.conversionCopied,
        parameters: {
          AnalyticsEvents.fromCurrency: from,
          AnalyticsEvents.toCurrency: to,
        },
      ),
    );
  }

  Future<void> logRecentConversionApplied() async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.recentConversionApplied,
      ),
    );
  }

  Future<void> logSettingsChanged(String settingKey) async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.settingsChanged,
        parameters: {AnalyticsEvents.settingKey: settingKey},
      ),
    );
  }

  Future<void> logAdImpression(String adType) async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.adImpression,
        parameters: {AnalyticsEvents.adType: adType},
      ),
    );
  }

  Future<void> logRewardedPremiumGranted() async {
    await _safeLog(
      () => _analytics.logEvent(name: AnalyticsEvents.rewardedPremiumGranted),
    );
  }

  Future<void> logError(String errorType, {String? message}) async {
    await _safeLog(
      () => _analytics.logEvent(
        name: AnalyticsEvents.appError,
        parameters: {
          AnalyticsEvents.errorType: errorType,
          'message': ?message,
        },
      ),
    );
  }

  Future<void> _safeLog(Future<void> Function() action) async {
    try {
      await action();
    } catch (error, stackTrace) {
      AppLogger.error(
        'Analytics event failed',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
