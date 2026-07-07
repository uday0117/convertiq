import 'package:convertiq/domain/entities/conversion_result.dart';
import 'package:convertiq/domain/entities/currency.dart';
import 'package:convertiq/domain/entities/exchange_rates.dart';
import 'package:convertiq/domain/entities/time_series_rates.dart';

/// Contract for currency and exchange rate data access.
abstract class CurrencyRepository {
  Future<List<Currency>> getCurrencies();

  Future<ExchangeRates> getLatestRates({
    String? base,
    List<String>? symbols,
  });

  Future<ExchangeRates> getHistoricalRates({
    required DateTime date,
    String? base,
    List<String>? symbols,
  });

  Future<TimeSeriesRates> getTimeSeriesRates({
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  });

  Future<ConversionResult> convertAmount({
    required String from,
    required String to,
    required double amount,
    DateTime? date,
  });
}
