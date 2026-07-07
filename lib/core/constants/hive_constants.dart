/// Hive box names and storage keys.
abstract final class HiveConstants {
  static const String appBox = 'app_box';
  static const String cacheBox = 'cache_box';

  // App metadata
  static const String appInfoKey = 'app_info';

  // API data cache keys
  static const String currenciesKey = 'currencies';

  // User preferences (stored in app_box)
  static const String favoritesKey = 'favorites';
  static const String recentConversionsKey = 'recent_conversions';
  static const String appSettingsKey = 'app_settings';
  static const String rateAlertsKey = 'rate_alerts';

  /// Maximum number of recent conversions to retain.
  static const int maxRecentConversions = 20;

  /// Maximum active rate alerts.
  static const int maxRateAlerts = 10;
}
