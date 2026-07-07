import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/features/historical_rates/models/chart_data_point.dart';
import 'package:convertiq/features/historical_rates/models/chart_period.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// Line chart visualizing historical exchange rates using fl_chart.
class ExchangeRateLineChart extends StatelessWidget {
  const ExchangeRateLineChart({
    super.key,
    required this.dataPoints,
    required this.period,
    required this.formatRate,
    required this.currencyCode,
  });

  final List<ChartDataPoint> dataPoints;
  final ChartPeriod period;
  final String Function(double value) formatRate;
  final String currencyCode;

  static const _chartHeight = 240.0;

  @override
  Widget build(BuildContext context) {
    if (dataPoints.length < 2) {
      return SizedBox(
        height: _chartHeight,
        child: Center(
          child: Text(
            'Not enough data to display chart',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ),
      );
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final lineColor = colorScheme.primary;
    final areaColor = lineColor.withValues(alpha: 0.15);
    final rates = dataPoints.map((point) => point.rate).toList();
    final minRate = rates.reduce((a, b) => a < b ? a : b);
    final maxRate = rates.reduce((a, b) => a > b ? a : b);
    final padding = (maxRate - minRate) * 0.1;
    final chartMinY = minRate - (padding == 0 ? minRate * 0.01 : padding);
    final chartMaxY = maxRate + (padding == 0 ? maxRate * 0.01 : padding);
    final labelInterval = _labelInterval(dataPoints.length);

    return SizedBox(
      height: _chartHeight,
      child: Padding(
        padding: const EdgeInsets.only(top: 8, right: 8),
        child: LineChart(
          _buildChartData(
            context: context,
            lineColor: lineColor,
            areaColor: areaColor,
            chartMinY: chartMinY,
            chartMaxY: chartMaxY,
            labelInterval: labelInterval,
          ),
          duration: AppConstants.animationDuration,
        ),
      ),
    );
  }

  LineChartData _buildChartData({
    required BuildContext context,
    required Color lineColor,
    required Color areaColor,
    required double chartMinY,
    required double chartMaxY,
    required int labelInterval,
  }) {
    final theme = Theme.of(context);
    final gridColor = theme.colorScheme.outlineVariant.withValues(alpha: 0.4);

    return LineChartData(
      minX: 0,
      maxX: (dataPoints.length - 1).toDouble(),
      minY: chartMinY,
      maxY: chartMaxY,
      clipData: const FlClipData.all(),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: (chartMaxY - chartMinY) / 4,
        getDrawingHorizontalLine: (_) => FlLine(
          color: gridColor,
          strokeWidth: 1,
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border(
          bottom: BorderSide(color: gridColor),
          left: BorderSide(color: gridColor),
        ),
      ),
      titlesData: FlTitlesData(
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 28,
            interval: labelInterval.toDouble(),
            getTitlesWidget: (value, meta) {
              final index = value.round();
              if (index < 0 || index >= dataPoints.length) {
                return const SizedBox.shrink();
              }
              if (index % labelInterval != 0 && index != dataPoints.length - 1) {
                return const SizedBox.shrink();
              }

              return SideTitleWidget(
                meta: meta,
                child: Text(
                  _formatAxisDate(dataPoints[index].date),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              );
            },
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 52,
            interval: (chartMaxY - chartMinY) / 4,
            getTitlesWidget: (value, meta) {
              return Text(
                formatRate(value),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.right,
              );
            },
          ),
        ),
      ),
      lineTouchData: LineTouchData(
        handleBuiltInTouches: true,
        touchTooltipData: LineTouchTooltipData(
          getTooltipColor: (_) => theme.colorScheme.inverseSurface,
          getTooltipItems: (touchedSpots) {
            return touchedSpots.map((spot) {
              final index = spot.x.round();
              if (index < 0 || index >= dataPoints.length) {
                return null;
              }

              final point = dataPoints[index];
              return LineTooltipItem(
                '${_formatTooltipDate(point.date)}\n'
                '${formatRate(point.rate)} $currencyCode',
                TextStyle(
                  color: theme.colorScheme.onInverseSurface,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              );
            }).toList();
          },
        ),
      ),
      lineBarsData: [
        LineChartBarData(
          spots: [
            for (var i = 0; i < dataPoints.length; i++)
              FlSpot(i.toDouble(), dataPoints[i].rate),
          ],
          isCurved: dataPoints.length > 3,
          curveSmoothness: 0.2,
          color: lineColor,
          barWidth: 2.5,
          isStrokeCapRound: true,
          dotData: FlDotData(
            show: dataPoints.length <= 14,
            getDotPainter: (spot, percent, barData, index) {
              return FlDotCirclePainter(
                radius: 3,
                color: lineColor,
                strokeWidth: 1.5,
                strokeColor: theme.colorScheme.surface,
              );
            },
          ),
          belowBarData: BarAreaData(
            show: true,
            color: areaColor,
          ),
        ),
      ],
    );
  }

  int _labelInterval(int pointCount) {
    return switch (period) {
      ChartPeriod.sevenDays => 1,
      ChartPeriod.thirtyDays => 5,
      ChartPeriod.ninetyDays => 15,
      ChartPeriod.oneYear => 30,
    }.clamp(1, pointCount);
  }

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  String _formatAxisDate(DateTime date) {
    final month = _months[date.month - 1];
    return switch (period) {
      ChartPeriod.sevenDays => '${_weekdays[date.weekday - 1]} ${date.day}',
      ChartPeriod.thirtyDays => '${date.day} $month',
      ChartPeriod.ninetyDays => '${date.day} $month',
      ChartPeriod.oneYear => month,
    };
  }

  String _formatTooltipDate(DateTime date) {
    final month = _months[date.month - 1];
    return '${date.day} $month ${date.year}';
  }
}
