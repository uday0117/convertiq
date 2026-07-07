import 'package:convertiq/data/models/app_info_model.dart';
import 'package:convertiq/data/models/app_settings_model.dart';
import 'package:convertiq/data/models/conversion_result_model.dart';
import 'package:convertiq/data/models/rate_alert_model.dart';

/// Contract for local data sources.
///
/// Handles app metadata, user preferences, and locally persisted data.
abstract class AppLocalDataSource {
  Future<AppInfoModel?> getCachedAppInfo();
  Future<void> cacheAppInfo(AppInfoModel appInfo);

  Future<List<String>> getFavoriteCurrencies();
  Future<void> saveFavoriteCurrencies(List<String> currencyCodes);

  Future<List<ConversionResultModel>> getRecentConversions();
  Future<void> saveRecentConversions(List<ConversionResultModel> conversions);

  Future<AppSettingsModel> getAppSettings();
  Future<void> saveAppSettings(AppSettingsModel settings);

  Future<List<RateAlertModel>> getRateAlerts();
  Future<void> saveRateAlerts(List<RateAlertModel> alerts);
}
