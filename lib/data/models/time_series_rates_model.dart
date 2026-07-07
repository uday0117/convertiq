import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/data/models/model.dart';
import 'package:convertiq/domain/entities/time_series_rates.dart';

class TimeSeriesRatesModel extends Model {
  const TimeSeriesRatesModel({
    required this.amount,
    required this.base,
    required this.startDate,
    required this.endDate,
    required this.rates,
  });

  factory TimeSeriesRatesModel.fromJson(Map<String, dynamic> json) {
    final ratesJson = json['rates'];
    if (ratesJson is! Map) {
      throw const ParseException('Invalid time series rates response');
    }

    final parsedRates = <DateTime, Map<String, double>>{};
    for (final entry in ratesJson.entries) {
      final dayRates = entry.value;
      if (dayRates is! Map) {
        throw const ParseException('Invalid time series day rates');
      }

      parsedRates[DateTime.parse(entry.key as String)] = dayRates.map(
        (key, value) => MapEntry(key as String, _parseDouble(value)),
      );
    }

    return TimeSeriesRatesModel(
      amount: _parseDouble(json['amount']),
      base: json['base'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      rates: parsedRates,
    );
  }

  factory TimeSeriesRatesModel.fromEntity(TimeSeriesRates entity) {
    return TimeSeriesRatesModel(
      amount: entity.amount,
      base: entity.base,
      startDate: entity.startDate,
      endDate: entity.endDate,
      rates: entity.rates,
    );
  }

  final double amount;
  final String base;
  final DateTime startDate;
  final DateTime endDate;
  final Map<DateTime, Map<String, double>> rates;

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'base': base,
        'start_date': startDate.toIso8601String(),
        'end_date': endDate.toIso8601String(),
        'rates': rates.map(
          (date, dayRates) => MapEntry(date.toIso8601String(), dayRates),
        ),
      };

  @override
  TimeSeriesRates toEntity() => TimeSeriesRates(
        amount: amount,
        base: base,
        startDate: startDate,
        endDate: endDate,
        rates: rates,
      );

  static double _parseDouble(Object? value) {
    if (value is num) return value.toDouble();
    throw const ParseException('Expected numeric rate value');
  }
}
