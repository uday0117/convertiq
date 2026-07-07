import 'dart:math';

import 'package:convertiq/features/historical_rates/models/chart_data_point.dart';

/// Aggregated statistics for a historical rate series.
class RateStatistics {
  const RateStatistics({
    required this.highest,
    required this.lowest,
    required this.average,
    required this.percentageChange,
    required this.currentRate,
    required this.startRate,
  });

  final double highest;
  final double lowest;
  final double average;
  final double percentageChange;
  final double currentRate;
  final double startRate;

  bool get isPositiveChange => percentageChange >= 0;

  static RateStatistics? fromDataPoints(List<ChartDataPoint> points) {
    if (points.isEmpty) return null;

    final rates = points.map((point) => point.rate).toList();
    final highest = rates.reduce(max);
    final lowest = rates.reduce(min);
    final average = rates.reduce((sum, rate) => sum + rate) / rates.length;
    final startRate = rates.first;
    final currentRate = rates.last;
    final percentageChange = startRate == 0
        ? 0.0
        : ((currentRate - startRate) / startRate) * 100;

    return RateStatistics(
      highest: highest,
      lowest: lowest,
      average: average,
      percentageChange: percentageChange,
      currentRate: currentRate,
      startRate: startRate,
    );
  }
}
