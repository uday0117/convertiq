import 'package:convertiq/core/base/base_repository.dart';
import 'package:convertiq/core/constants/hive_constants.dart';
import 'package:convertiq/data/datasources/local/app_local_data_source.dart';
import 'package:convertiq/data/models/app_settings_model.dart';
import 'package:convertiq/data/models/conversion_result_model.dart';
import 'package:convertiq/data/models/rate_alert_model.dart';
import 'package:convertiq/domain/entities/app_settings.dart';
import 'package:convertiq/domain/entities/conversion_result.dart';
import 'package:convertiq/domain/entities/rate_alert.dart';
import 'package:convertiq/domain/entities/recent_conversion.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';

/// Repository for favorites, recent conversions, and app settings.
final class UserPreferencesRepositoryImpl extends BaseRepository
    implements UserPreferencesRepository {
  UserPreferencesRepositoryImpl({
    required AppLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final AppLocalDataSource _localDataSource;

  @override
  Future<List<String>> getFavoriteCurrencies() {
    return guard(_localDataSource.getFavoriteCurrencies);
  }

  @override
  Future<void> addFavorite(String currencyCode) {
    return guard(() async {
      final code = currencyCode.toUpperCase();
      final favorites = await _localDataSource.getFavoriteCurrencies();
      if (favorites.contains(code)) return;
      await _localDataSource.saveFavoriteCurrencies([...favorites, code]);
    });
  }

  @override
  Future<void> removeFavorite(String currencyCode) {
    return guard(() async {
      final code = currencyCode.toUpperCase();
      final favorites = await _localDataSource.getFavoriteCurrencies();
      await _localDataSource.saveFavoriteCurrencies(
        favorites.where((item) => item != code).toList(),
      );
    });
  }

  @override
  Future<bool> isFavorite(String currencyCode) {
    return guard(() async {
      final favorites = await _localDataSource.getFavoriteCurrencies();
      return favorites.contains(currencyCode.toUpperCase());
    });
  }

  @override
  Future<List<RecentConversion>> getRecentConversions() {
    return guard(() async {
      final models = await _localDataSource.getRecentConversions();
      return models.map((model) => model.toRecentConversionEntity()).toList();
    });
  }

  @override
  Future<void> addRecentConversion(ConversionResult conversion) {
    return guard(() async {
      final existing = await _localDataSource.getRecentConversions();
      final entry = ConversionResultModel.fromEntity(conversion);

      final updated = [
        entry,
        ...existing.where(
          (item) =>
              item.fromCurrency != entry.fromCurrency ||
              item.toCurrency != entry.toCurrency,
        ),
      ].take(HiveConstants.maxRecentConversions).toList();

      await _localDataSource.saveRecentConversions(updated);
    });
  }

  @override
  Future<void> clearRecentConversions() {
    return guard(() => _localDataSource.saveRecentConversions([]));
  }

  @override
  Future<AppSettings> getAppSettings() {
    return guard(() async {
      final model = await _localDataSource.getAppSettings();
      return model.toEntity();
    });
  }

  @override
  Future<void> updateAppSettings(AppSettings settings) {
    return guard(
      () => _localDataSource.saveAppSettings(
        AppSettingsModel.fromEntity(settings),
      ),
    );
  }

  @override
  Future<List<RateAlert>> getRateAlerts() {
    return guard(() async {
      final models = await _localDataSource.getRateAlerts();
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<void> addRateAlert(RateAlert alert) {
    return guard(() async {
      final existing = await _localDataSource.getRateAlerts();
      final updated = [
        RateAlertModel.fromEntity(alert),
        ...existing.where((item) => item.id != alert.id),
      ].take(HiveConstants.maxRateAlerts).toList();
      await _localDataSource.saveRateAlerts(updated);
    });
  }

  @override
  Future<void> removeRateAlert(String alertId) {
    return guard(() async {
      final existing = await _localDataSource.getRateAlerts();
      await _localDataSource.saveRateAlerts(
        existing.where((item) => item.id != alertId).toList(),
      );
    });
  }

  @override
  Future<void> saveRateAlerts(List<RateAlert> alerts) {
    return guard(
      () => _localDataSource.saveRateAlerts(
        alerts.map(RateAlertModel.fromEntity).toList(),
      ),
    );
  }
}
