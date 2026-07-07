import 'package:convertiq/domain/entities/entity.dart';

/// Result of converting an amount between two currencies.
class ConversionResult extends Entity {
  const ConversionResult({
    required this.fromCurrency,
    required this.toCurrency,
    required this.amount,
    required this.convertedAmount,
    required this.rate,
    required this.date,
  });

  final String fromCurrency;
  final String toCurrency;
  final double amount;
  final double convertedAmount;
  final double rate;
  final DateTime date;
}
