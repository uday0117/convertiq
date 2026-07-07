import 'package:convertiq/domain/entities/app_settings.dart';
import 'package:convertiq/domain/entities/conversion_result.dart';
import 'package:convertiq/domain/entities/rate_alert.dart';
import 'package:convertiq/domain/entities/recent_conversion.dart';

/// Contract for user preferences stored locally.
abstract class UserPreferencesRepository {
  Future<List<String>> getFavoriteCurrencies();

  Future<void> addFavorite(String currencyCode);

  Future<void> removeFavorite(String currencyCode);

  Future<bool> isFavorite(String currencyCode);

  Future<List<RecentConversion>> getRecentConversions();

  Future<void> addRecentConversion(ConversionResult conversion);

  Future<void> clearRecentConversions();

  Future<AppSettings> getAppSettings();

  Future<void> updateAppSettings(AppSettings settings);

  Future<List<RateAlert>> getRateAlerts();

  Future<void> addRateAlert(RateAlert alert);

  Future<void> removeRateAlert(String alertId);

  Future<void> saveRateAlerts(List<RateAlert> alerts);
}
