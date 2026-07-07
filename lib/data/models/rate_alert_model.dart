import 'package:convertiq/data/models/model.dart';
import 'package:convertiq/domain/entities/rate_alert.dart';

class RateAlertModel extends Model {
  const RateAlertModel({
    required this.id,
    required this.fromCurrency,
    required this.toCurrency,
    required this.targetRate,
    required this.notifyWhenAbove,
    required this.createdAt,
    this.triggeredAt,
  });

  factory RateAlertModel.fromJson(Map<String, dynamic> json) {
    return RateAlertModel(
      id: json['id'] as String,
      fromCurrency: json['from_currency'] as String,
      toCurrency: json['to_currency'] as String,
      targetRate: (json['target_rate'] as num).toDouble(),
      notifyWhenAbove: json['notify_when_above'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      triggeredAt: json['triggered_at'] != null
          ? DateTime.parse(json['triggered_at'] as String)
          : null,
    );
  }

  factory RateAlertModel.fromEntity(RateAlert entity) {
    return RateAlertModel(
      id: entity.id,
      fromCurrency: entity.fromCurrency,
      toCurrency: entity.toCurrency,
      targetRate: entity.targetRate,
      notifyWhenAbove: entity.notifyWhenAbove,
      createdAt: entity.createdAt,
      triggeredAt: entity.triggeredAt,
    );
  }

  final String id;
  final String fromCurrency;
  final String toCurrency;
  final double targetRate;
  final bool notifyWhenAbove;
  final DateTime createdAt;
  final DateTime? triggeredAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'from_currency': fromCurrency,
        'to_currency': toCurrency,
        'target_rate': targetRate,
        'notify_when_above': notifyWhenAbove,
        'created_at': createdAt.toIso8601String(),
        if (triggeredAt != null) 'triggered_at': triggeredAt!.toIso8601String(),
      };

  @override
  RateAlert toEntity() => RateAlert(
        id: id,
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        targetRate: targetRate,
        notifyWhenAbove: notifyWhenAbove,
        createdAt: createdAt,
        triggeredAt: triggeredAt,
      );
}
