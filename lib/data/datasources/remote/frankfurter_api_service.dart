import 'package:convertiq/core/constants/frankfurter_constants.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/network/api_client.dart';
import 'package:convertiq/core/utils/extensions.dart';
import 'package:convertiq/data/models/currency_model.dart';
import 'package:convertiq/data/models/exchange_rates_model.dart';
import 'package:convertiq/data/models/time_series_rates_model.dart';

/// Contract for Frankfurter HTTP API calls.
abstract class FrankfurterApiService {
  Future<List<CurrencyModel>> fetchCurrencies();

  Future<ExchangeRatesModel> fetchLatestRates({
    String? base,
    List<String>? symbols,
  });

  Future<ExchangeRatesModel> fetchHistoricalRates({
    required DateTime date,
    String? base,
    List<String>? symbols,
  });

  Future<TimeSeriesRatesModel> fetchTimeSeriesRates({
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  });
}

/// Frankfurter API implementation backed by a dedicated [ApiClient].
final class FrankfurterApiServiceImpl implements FrankfurterApiService {
  FrankfurterApiServiceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  @override
  Future<List<CurrencyModel>> fetchCurrencies() async {
    return _apiClient.get<List<CurrencyModel>>(
      FrankfurterConstants.currencies,
      parser: (data) {
        if (data is! Map<String, dynamic>) {
          throw const ParseException('Invalid currencies response');
        }

        return data.entries
            .map((entry) => CurrencyModel.fromEntry(entry.key, entry.value as String))
            .toList()
          ..sort((a, b) => a.code.compareTo(b.code));
      },
    );
  }

  @override
  Future<ExchangeRatesModel> fetchLatestRates({
    String? base,
    List<String>? symbols,
  }) {
    return _apiClient.get<ExchangeRatesModel>(
      FrankfurterConstants.latestRates,
      queryParameters: _buildQueryParameters(base: base, symbols: symbols),
      parser: _parseExchangeRates,
    );
  }

  @override
  Future<ExchangeRatesModel> fetchHistoricalRates({
    required DateTime date,
    String? base,
    List<String>? symbols,
  }) {
    return _apiClient.get<ExchangeRatesModel>(
      '/v1/${date.toIsoDate()}',
      queryParameters: _buildQueryParameters(base: base, symbols: symbols),
      parser: _parseExchangeRates,
    );
  }

  @override
  Future<TimeSeriesRatesModel> fetchTimeSeriesRates({
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  }) {
    final endSegment = endDate != null ? endDate.toIsoDate() : '';
    final path = '/v1/${startDate.toIsoDate()}..$endSegment';

    return _apiClient.get<TimeSeriesRatesModel>(
      path,
      queryParameters: _buildQueryParameters(base: base, symbols: symbols),
      parser: (data) {
        if (data is! Map<String, dynamic>) {
          throw const ParseException('Invalid time series rates response');
        }
        return TimeSeriesRatesModel.fromJson(data);
      },
    );
  }

  Map<String, dynamic> _buildQueryParameters({
    String? base,
    List<String>? symbols,
  }) {
    final params = <String, dynamic>{};

    if (base != null && base.isNotEmpty) {
      params['base'] = base.toUpperCase();
    }

    if (symbols != null && symbols.isNotEmpty) {
      params['symbols'] = symbols.map((s) => s.toUpperCase()).join(',');
    }

    return params;
  }

  ExchangeRatesModel _parseExchangeRates(dynamic data) {
    if (data is! Map<String, dynamic>) {
      throw const ParseException('Invalid exchange rates response');
    }
    return ExchangeRatesModel.fromJson(data);
  }
}
