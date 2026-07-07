import 'package:convertiq/data/models/model.dart';
import 'package:convertiq/domain/entities/conversion_result.dart';
import 'package:convertiq/domain/entities/recent_conversion.dart';

class ConversionResultModel extends Model {
  const ConversionResultModel({
    required this.fromCurrency,
    required this.toCurrency,
    required this.amount,
    required this.convertedAmount,
    required this.rate,
    required this.date,
    this.convertedAt,
  });

  factory ConversionResultModel.fromJson(Map<String, dynamic> json) {
    return ConversionResultModel(
      fromCurrency: json['from_currency'] as String,
      toCurrency: json['to_currency'] as String,
      amount: (json['amount'] as num).toDouble(),
      convertedAmount: (json['converted_amount'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      convertedAt: json['converted_at'] != null
          ? DateTime.parse(json['converted_at'] as String)
          : null,
    );
  }

  factory ConversionResultModel.fromEntity(ConversionResult entity) {
    return ConversionResultModel(
      fromCurrency: entity.fromCurrency,
      toCurrency: entity.toCurrency,
      amount: entity.amount,
      convertedAmount: entity.convertedAmount,
      rate: entity.rate,
      date: entity.date,
      convertedAt: DateTime.now(),
    );
  }

  final String fromCurrency;
  final String toCurrency;
  final double amount;
  final double convertedAmount;
  final double rate;
  final DateTime date;
  final DateTime? convertedAt;

  Map<String, dynamic> toJson() => {
        'from_currency': fromCurrency,
        'to_currency': toCurrency,
        'amount': amount,
        'converted_amount': convertedAmount,
        'rate': rate,
        'date': date.toIso8601String(),
        if (convertedAt != null) 'converted_at': convertedAt!.toIso8601String(),
      };

  @override
  ConversionResult toEntity() => ConversionResult(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        amount: amount,
        convertedAmount: convertedAmount,
        rate: rate,
        date: date,
      );

  RecentConversion toRecentConversionEntity() => RecentConversion(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        amount: amount,
        convertedAmount: convertedAmount,
        rate: rate,
        date: date,
        convertedAt: convertedAt ?? DateTime.now(),
      );
}
