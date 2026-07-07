/// Firebase Analytics event and parameter names.
abstract final class AnalyticsEvents {
  static const String screenView = 'screen_view';
  static const String currencyConverted = 'currency_converted';
  static const String currenciesSwapped = 'currencies_swapped';
  static const String historicalRatesViewed = 'historical_rates_viewed';
  static const String conversionShared = 'conversion_shared';
  static const String conversionCopied = 'conversion_copied';
  static const String recentConversionApplied = 'recent_conversion_applied';
  static const String settingsChanged = 'settings_changed';
  static const String adImpression = 'ad_impression';
  static const String rewardedPremiumGranted = 'rewarded_premium_granted';
  static const String appError = 'app_error';

  static const String fromCurrency = 'from_currency';
  static const String toCurrency = 'to_currency';
  static const String amount = 'amount';
  static const String period = 'period';
  static const String settingKey = 'setting_key';
  static const String adType = 'ad_type';
  static const String errorType = 'error_type';
}
