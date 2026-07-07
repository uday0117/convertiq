import 'package:convertiq/data/models/currency_model.dart';
import 'package:convertiq/data/models/exchange_rates_model.dart';
import 'package:convertiq/data/models/time_series_rates_model.dart';

/// Contract for caching currency and exchange rate data locally.
abstract class CurrencyLocalDataSource {
  Future<List<CurrencyModel>?> getCachedCurrencies();
  Future<void> cacheCurrencies(List<CurrencyModel> currencies);

  Future<ExchangeRatesModel?> getCachedLatestRates({
    String? base,
    List<String>? symbols,
  });
  Future<void> cacheLatestRates(
    ExchangeRatesModel rates, {
    String? base,
    List<String>? symbols,
  });

  Future<ExchangeRatesModel?> getCachedHistoricalRates({
    required DateTime date,
    String? base,
    List<String>? symbols,
  });
  Future<void> cacheHistoricalRates(
    ExchangeRatesModel rates, {
    required DateTime date,
    String? base,
    List<String>? symbols,
  });

  Future<TimeSeriesRatesModel?> getCachedTimeSeriesRates({
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  });
  Future<void> cacheTimeSeriesRates(
    TimeSeriesRatesModel rates, {
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  });
}
