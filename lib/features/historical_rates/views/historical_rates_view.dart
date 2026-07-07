import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:convertiq/core/widgets/empty_state.dart';
import 'package:convertiq/core/widgets/skeletons/historical_rates_skeleton.dart';
import 'package:convertiq/features/historical_rates/controllers/historical_rates_controller.dart';
import 'package:convertiq/features/historical_rates/widgets/exchange_rate_line_chart.dart';
import 'package:convertiq/features/historical_rates/widgets/period_selector.dart';
import 'package:convertiq/features/historical_rates/widgets/rate_statistics_grid.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen showing historical exchange rates with chart and statistics.
class HistoricalRatesView extends GetView<HistoricalRatesController> {
  const HistoricalRatesView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Rate History',
      showBackButton: true,
      body: Obx(() {
        if (controller.isLoading.value && controller.chartDataPoints.isEmpty) {
          return const HistoricalRatesSkeleton();
        }

        if (controller.hasLoadError.value && controller.chartDataPoints.isEmpty) {
          return EmptyState(
            title: 'Unable to load rate history',
            message: controller.errorMessage.value,
            icon: Icons.show_chart_rounded,
            actionLabel: 'Retry',
            onAction: controller.retry,
          );
        }

        return _HistoricalRatesBody(controller: controller);
      }),
    );
  }
}

class _HistoricalRatesBody extends StatelessWidget {
  const _HistoricalRatesBody({required this.controller});

  final HistoricalRatesController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(() {
      final stats = controller.statistics.value;
      final isLoading = controller.isLoading.value;

      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    controller.pairLabel,
                    style: theme.textTheme.titleLarge,
                  ),
                  if (stats != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Current: ${controller.formatRate(stats.currentRate)} '
                      '${controller.toCurrency.value}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  PeriodSelector(
                    selectedPeriod: controller.selectedPeriod.value,
                    onPeriodSelected: controller.selectPeriod,
                    enabled: !isLoading,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            AppCard(
              padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
              child: Stack(
                children: [
                  RepaintBoundary(
                    child: ExchangeRateLineChart(
                      dataPoints: controller.chartDataPoints,
                      period: controller.selectedPeriod.value,
                      formatRate: controller.formatRate,
                      currencyCode: controller.toCurrency.value,
                    ),
                  ),
                  if (isLoading)
                    Positioned.fill(
                      child: ColoredBox(
                        color: theme.colorScheme.surface.withValues(alpha: 0.6),
                        child: const Center(
                          child: SizedBox(
                            height: 28,
                            width: 28,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (stats != null) ...[
              const SizedBox(height: 12),
              RateStatisticsGrid(
                statistics: stats,
                formatRate: controller.formatRate,
                formatPercentage: controller.formatPercentage,
              ),
            ],
          ],
        ),
      );
    });
  }
}
