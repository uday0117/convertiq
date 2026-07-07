import 'package:convertiq/core/constants/hive_constants.dart';
import 'package:convertiq/core/database/hive_service.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/utils/cache_key_builder.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:convertiq/data/datasources/local/currency_local_data_source.dart';
import 'package:convertiq/data/models/currency_model.dart';
import 'package:convertiq/data/models/exchange_rates_model.dart';
import 'package:convertiq/data/models/time_series_rates_model.dart';

/// Hive-backed cache for currency and exchange rate API responses.
final class CurrencyLocalDataSourceImpl implements CurrencyLocalDataSource {
  CurrencyLocalDataSourceImpl({required HiveService hiveService})
      : _hiveService = hiveService;

  final HiveService _hiveService;
  static const _tag = 'CurrencyLocalDataSource';

  @override
  Future<List<CurrencyModel>?> getCachedCurrencies() async {
    return _readList(
      HiveConstants.currenciesKey,
      CurrencyModel.fromJson,
    );
  }

  @override
  Future<void> cacheCurrencies(List<CurrencyModel> currencies) async {
    await _writeList(
      HiveConstants.currenciesKey,
      currencies.map((model) => model.toJson()).toList(),
    );
  }

  @override
  Future<ExchangeRatesModel?> getCachedLatestRates({
    String? base,
    List<String>? symbols,
  }) {
    return _readModel(
      CacheKeyBuilder.latestRates(base: base, symbols: symbols),
      ExchangeRatesModel.fromJson,
    );
  }

  @override
  Future<void> cacheLatestRates(
    ExchangeRatesModel rates, {
    String? base,
    List<String>? symbols,
  }) async {
    await _writeModel(
      CacheKeyBuilder.latestRates(base: base, symbols: symbols),
      rates.toJson(),
    );
  }

  @override
  Future<ExchangeRatesModel?> getCachedHistoricalRates({
    required DateTime date,
    String? base,
    List<String>? symbols,
  }) {
    return _readModel(
      CacheKeyBuilder.historicalRates(
        date: date,
        base: base,
        symbols: symbols,
      ),
      ExchangeRatesModel.fromJson,
    );
  }

  @override
  Future<void> cacheHistoricalRates(
    ExchangeRatesModel rates, {
    required DateTime date,
    String? base,
    List<String>? symbols,
  }) async {
    await _writeModel(
      CacheKeyBuilder.historicalRates(
        date: date,
        base: base,
        symbols: symbols,
      ),
      rates.toJson(),
    );
  }

  @override
  Future<TimeSeriesRatesModel?> getCachedTimeSeriesRates({
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  }) {
    return _readModel(
      CacheKeyBuilder.timeSeriesRates(
        startDate: startDate,
        endDate: endDate,
        base: base,
        symbols: symbols,
      ),
      TimeSeriesRatesModel.fromJson,
    );
  }

  @override
  Future<void> cacheTimeSeriesRates(
    TimeSeriesRatesModel rates, {
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  }) async {
    await _writeModel(
      CacheKeyBuilder.timeSeriesRates(
        startDate: startDate,
        endDate: endDate,
        base: base,
        symbols: symbols,
      ),
      rates.toJson(),
    );
  }

  Future<T?> _readModel<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      await _hiveService.openBox(HiveConstants.cacheBox);
      final cached = _hiveService.get(HiveConstants.cacheBox, key);
      if (cached is! Map) return null;
      return fromJson(Map<String, dynamic>.from(cached));
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to read cache key: $key',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  Future<void> _writeModel(String key, Map<String, dynamic> value) async {
    try {
      await _hiveService.put(HiveConstants.cacheBox, key, value);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to write cache key: $key',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  Future<List<T>?> _readList<T>(
    String key,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      await _hiveService.openBox(HiveConstants.cacheBox);
      final cached = _hiveService.get(HiveConstants.cacheBox, key);
      if (cached is! List) return null;

      return cached
          .whereType<Map>()
          .map((item) => fromJson(Map<String, dynamic>.from(item)))
          .toList();
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to read cache list: $key',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }

  Future<void> _writeList(String key, List<Map<String, dynamic>> value) async {
    try {
      await _hiveService.put(HiveConstants.cacheBox, key, value);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to write cache list: $key',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
      throw CacheException(error.toString());
    }
  }
}
