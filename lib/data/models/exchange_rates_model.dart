import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/data/models/model.dart';
import 'package:convertiq/domain/entities/exchange_rates.dart';

class ExchangeRatesModel extends Model {
  const ExchangeRatesModel({
    required this.amount,
    required this.base,
    required this.date,
    required this.rates,
  });

  factory ExchangeRatesModel.fromJson(Map<String, dynamic> json) {
    final ratesJson = json['rates'];
    if (ratesJson is! Map) {
      throw const ParseException('Invalid exchange rates response');
    }

    return ExchangeRatesModel(
      amount: _parseDouble(json['amount']),
      base: json['base'] as String,
      date: DateTime.parse(json['date'] as String),
      rates: ratesJson.map(
        (key, value) => MapEntry(key as String, _parseDouble(value)),
      ),
    );
  }

  factory ExchangeRatesModel.fromEntity(ExchangeRates entity) {
    return ExchangeRatesModel(
      amount: entity.amount,
      base: entity.base,
      date: entity.date,
      rates: entity.rates,
    );
  }

  final double amount;
  final String base;
  final DateTime date;
  final Map<String, double> rates;

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'base': base,
        'date': date.toIso8601String(),
        'rates': rates,
      };

  @override
  ExchangeRates toEntity() => ExchangeRates(
        amount: amount,
        base: base,
        date: date,
        rates: rates,
      );

  static double _parseDouble(Object? value) {
    if (value is num) return value.toDouble();
    throw const ParseException('Expected numeric rate value');
  }
}
