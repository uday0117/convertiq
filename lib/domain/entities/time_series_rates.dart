import 'package:convertiq/domain/entities/entity.dart';

/// Exchange rates over a date range, keyed by date.
class TimeSeriesRates extends Entity {
  const TimeSeriesRates({
    required this.amount,
    required this.base,
    required this.startDate,
    required this.endDate,
    required this.rates,
  });

  final double amount;
  final String base;
  final DateTime startDate;
  final DateTime endDate;

  /// Rates keyed by date, then by target currency code.
  final Map<DateTime, Map<String, double>> rates;
}
