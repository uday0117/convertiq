import 'package:convertiq/domain/entities/entity.dart';

/// Exchange rates for a base currency on a specific date.
class ExchangeRates extends Entity {
  const ExchangeRates({
    required this.amount,
    required this.base,
    required this.date,
    required this.rates,
  });

  final double amount;
  final String base;
  final DateTime date;
  final Map<String, double> rates;
}
