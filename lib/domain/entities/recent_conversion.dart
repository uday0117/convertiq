import 'package:convertiq/domain/entities/conversion_result.dart';

/// A conversion result with the timestamp it was performed.
class RecentConversion extends ConversionResult {
  const RecentConversion({
    required super.fromCurrency,
    required super.toCurrency,
    required super.amount,
    required super.convertedAmount,
    required super.rate,
    required super.date,
    required this.convertedAt,
  });

  final DateTime convertedAt;
}
