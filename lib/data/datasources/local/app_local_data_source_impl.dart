import 'package:convertiq/core/constants/hive_constants.dart';
import 'package:convertiq/core/database/hive_service.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:convertiq/data/datasources/local/app_local_data_source.dart';
import 'package:convertiq/data/models/app_info_model.dart';
import 'package:convertiq/data/models/app_settings_model.dart';
import 'package:convertiq/data/models/conversion_result_model.dart';
import 'package:convertiq/data/models/rate_alert_model.dart';

/// Local data source backed by Hive persistent storage.
final class AppLocalDataSourceImpl implements AppLocalDataSource {
  AppLocalDataSourceImpl({required HiveService hiveService})
      : _hiveService = hiveService;

  final HiveService _hiveService;
  static const _tag = 'AppLocalDataSource';

  @override
  Future<AppInfoModel?> getCachedAppInfo() async {
    try {
      await _hiveService.openBox(HiveConstants.cacheBox);

      final cached = _hiveService.get(
        HiveConstants.cacheBox,
        HiveConstants.appInfoKey,
      );

      if (cached is! Map) return null;

      return AppInfoModel.fromJson(Map<String, dynamic>.from(cached));
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to read cached app info',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<void> cacheAppInfo(AppInfoModel appInfo) async {
    try {
      await _hiveService.put(
        HiveConstants.cacheBox,
        HiveConstants.appInfoKey,
        appInfo.toJson(),
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to cache app info',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<List<String>> getFavoriteCurrencies() async {
    try {
      await _hiveService.openBox(HiveConstants.appBox);
      final cached = _hiveService.get(
        HiveConstants.appBox,
        HiveConstants.favoritesKey,
        defaultValue: <String>[],
      );

      if (cached is! List) return [];

      return cached.whereType<String>().toList();
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to read favorite currencies',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<void> saveFavoriteCurrencies(List<String> currencyCodes) async {
    try {
      await _hiveService.put(
        HiveConstants.appBox,
        HiveConstants.favoritesKey,
        currencyCodes,
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to save favorite currencies',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<List<ConversionResultModel>> getRecentConversions() async {
    try {
      await _hiveService.openBox(HiveConstants.appBox);
      final cached = _hiveService.get(
        HiveConstants.appBox,
        HiveConstants.recentConversionsKey,
        defaultValue: <Map>[],
      );

      if (cached is! List) return [];

      return cached
          .whereType<Map>()
          .map(
            (item) => ConversionResultModel.fromJson(
              Map<String, dynamic>.from(item),
            ),
          )
          .toList();
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to read recent conversions',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<void> saveRecentConversions(
    List<ConversionResultModel> conversions,
  ) async {
    try {
      await _hiveService.put(
        HiveConstants.appBox,
        HiveConstants.recentConversionsKey,
        conversions.map((model) => model.toJson()).toList(),
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to save recent conversions',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<AppSettingsModel> getAppSettings() async {
    try {
      await _hiveService.openBox(HiveConstants.appBox);
      final cached = _hiveService.get(
        HiveConstants.appBox,
        HiveConstants.appSettingsKey,
      );

      if (cached is! Map) return AppSettingsModel.defaults;

      return AppSettingsModel.fromJson(Map<String, dynamic>.from(cached));
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to read app settings',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<void> saveAppSettings(AppSettingsModel settings) async {
    try {
      await _hiveService.put(
        HiveConstants.appBox,
        HiveConstants.appSettingsKey,
        settings.toJson(),
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to save app settings',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<List<RateAlertModel>> getRateAlerts() async {
    try {
      await _hiveService.openBox(HiveConstants.appBox);
      final cached = _hiveService.get(
        HiveConstants.appBox,
        HiveConstants.rateAlertsKey,
        defaultValue: <Map>[],
      );

      if (cached is! List) return [];

      return cached
          .whereType<Map>()
          .map(
            (item) => RateAlertModel.fromJson(
              Map<String, dynamic>.from(item),
            ),
          )
          .toList();
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to read rate alerts',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  @override
  Future<void> saveRateAlerts(List<RateAlertModel> alerts) async {
    try {
      await _hiveService.put(
        HiveConstants.appBox,
        HiveConstants.rateAlertsKey,
        alerts.map((model) => model.toJson()).toList(),
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to save rate alerts',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }
}
