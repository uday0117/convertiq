import 'package:convertiq/core/base/base_repository.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
import 'package:convertiq/data/datasources/local/currency_local_data_source.dart';
import 'package:convertiq/data/datasources/remote/frankfurter_api_service.dart';
import 'package:convertiq/domain/entities/conversion_result.dart';
import 'package:convertiq/domain/entities/currency.dart';
import 'package:convertiq/domain/entities/exchange_rates.dart';
import 'package:convertiq/domain/entities/time_series_rates.dart';
import 'package:convertiq/domain/repositories/currency_repository.dart';

/// Repository bridging Frankfurter API responses and Hive cache.
final class CurrencyRepositoryImpl extends BaseRepository
    implements CurrencyRepository {
  CurrencyRepositoryImpl({
    required FrankfurterApiService apiService,
    required CurrencyLocalDataSource localDataSource,
    required ConnectivityService connectivityService,
  })  : _apiService = apiService,
        _localDataSource = localDataSource,
        _connectivityService = connectivityService;

  final FrankfurterApiService _apiService;
  final CurrencyLocalDataSource _localDataSource;
  final ConnectivityService _connectivityService;

  @override
  Future<List<Currency>> getCurrencies() {
    return guard(() async {
      final models = await _fetchWithCache(
        fetchRemote: _apiService.fetchCurrencies,
        getCached: _localDataSource.getCachedCurrencies,
        cache: _localDataSource.cacheCurrencies,
      );
      return models.map((model) => model.toEntity()).toList();
    });
  }

  @override
  Future<ExchangeRates> getLatestRates({
    String? base,
    List<String>? symbols,
  }) {
    return guard(() async {
      final model = await _fetchWithCache(
        fetchRemote: () => _apiService.fetchLatestRates(
          base: base,
          symbols: symbols,
        ),
        getCached: () => _localDataSource.getCachedLatestRates(
          base: base,
          symbols: symbols,
        ),
        cache: (rates) => _localDataSource.cacheLatestRates(
          rates,
          base: base,
          symbols: symbols,
        ),
      );
      return model.toEntity();
    });
  }

  @override
  Future<ExchangeRates> getHistoricalRates({
    required DateTime date,
    String? base,
    List<String>? symbols,
  }) {
    return guard(() async {
      final model = await _fetchWithCache(
        fetchRemote: () => _apiService.fetchHistoricalRates(
          date: date,
          base: base,
          symbols: symbols,
        ),
        getCached: () => _localDataSource.getCachedHistoricalRates(
          date: date,
          base: base,
          symbols: symbols,
        ),
        cache: (rates) => _localDataSource.cacheHistoricalRates(
          rates,
          base: base,
          symbols: symbols,
          date: date,
        ),
      );
      return model.toEntity();
    });
  }

  @override
  Future<TimeSeriesRates> getTimeSeriesRates({
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  }) {
    return guard(() async {
      final model = await _fetchWithCache(
        fetchRemote: () => _apiService.fetchTimeSeriesRates(
          startDate: startDate,
          endDate: endDate,
          base: base,
          symbols: symbols,
        ),
        getCached: () => _localDataSource.getCachedTimeSeriesRates(
          startDate: startDate,
          endDate: endDate,
          base: base,
          symbols: symbols,
        ),
        cache: (rates) => _localDataSource.cacheTimeSeriesRates(
          rates,
          startDate: startDate,
          endDate: endDate,
          base: base,
          symbols: symbols,
        ),
      );
      return model.toEntity();
    });
  }

  @override
  Future<ConversionResult> convertAmount({
    required String from,
    required String to,
    required double amount,
    DateTime? date,
  }) {
    return guard(() async {
      final fromCode = from.toUpperCase();
      final toCode = to.toUpperCase();

      if (fromCode == toCode) {
        return ConversionResult(
          fromCurrency: fromCode,
          toCurrency: toCode,
          amount: amount,
          convertedAmount: amount,
          rate: 1,
          date: date ?? DateTime.now(),
        );
      }

      final rates = date == null
          ? await getLatestRates(base: fromCode, symbols: [toCode])
          : await getHistoricalRates(
              date: date,
              base: fromCode,
              symbols: [toCode],
            );

      final rate = rates.rates[toCode];
      if (rate == null) {
        throw ValidationException('Rate not available for $toCode');
      }

      return ConversionResult(
        fromCurrency: fromCode,
        toCurrency: toCode,
        amount: amount,
        convertedAmount: amount * rate,
        rate: rate,
        date: rates.date,
      );
    });
  }

  Future<T> _fetchWithCache<T>({
    required Future<T> Function() fetchRemote,
    required Future<T?> Function() getCached,
    required Future<void> Function(T data) cache,
  }) async {
    final connected = await _connectivityService.isConnected;

    if (connected) {
      try {
        final remote = await fetchRemote();
        await cache(remote);
        return remote;
      } on AppException {
        final cached = await getCached();
        if (cached != null) return cached;
        rethrow;
      }
    }

    final cached = await getCached();
    if (cached != null) return cached;

    throw const CacheException(
      'No cached data available. Connect to the internet to fetch data.',
    );
  }
}
