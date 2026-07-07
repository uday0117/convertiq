import 'package:convertiq/domain/entities/entity.dart';

/// Alert that fires when an exchange rate crosses a target threshold.
class RateAlert extends Entity {
  const RateAlert({
    required this.id,
    required this.fromCurrency,
    required this.toCurrency,
    required this.targetRate,
    required this.notifyWhenAbove,
    required this.createdAt,
    this.triggeredAt,
  });

  final String id;
  final String fromCurrency;
  final String toCurrency;
  final double targetRate;
  final bool notifyWhenAbove;
  final DateTime createdAt;
  final DateTime? triggeredAt;

  bool get isActive => triggeredAt == null;

  String get pairLabel => '$fromCurrency → $toCurrency';

  RateAlert copyWith({
    String? id,
    String? fromCurrency,
    String? toCurrency,
    double? targetRate,
    bool? notifyWhenAbove,
    DateTime? createdAt,
    DateTime? triggeredAt,
    bool clearTriggeredAt = false,
  }) {
    return RateAlert(
      id: id ?? this.id,
      fromCurrency: fromCurrency ?? this.fromCurrency,
      toCurrency: toCurrency ?? this.toCurrency,
      targetRate: targetRate ?? this.targetRate,
      notifyWhenAbove: notifyWhenAbove ?? this.notifyWhenAbove,
      createdAt: createdAt ?? this.createdAt,
      triggeredAt: clearTriggeredAt ? null : (triggeredAt ?? this.triggeredAt),
    );
  }
}
