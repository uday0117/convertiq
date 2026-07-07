import 'package:convertiq/features/historical_rates/models/chart_period.dart';
import 'package:flutter/material.dart';

/// Segmented control for selecting chart time ranges.
class PeriodSelector extends StatelessWidget {
  const PeriodSelector({
    super.key,
    required this.selectedPeriod,
    required this.onPeriodSelected,
    this.enabled = true,
  });

  final ChartPeriod selectedPeriod;
  final ValueChanged<ChartPeriod> onPeriodSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SegmentedButton<ChartPeriod>(
      segments: ChartPeriod.valuesOrdered
          .map(
            (period) => ButtonSegment<ChartPeriod>(
              value: period,
              label: Text(period.label),
            ),
          )
          .toList(),
      selected: {selectedPeriod},
      onSelectionChanged: enabled
          ? (selection) => onPeriodSelected(selection.first)
          : null,
      style: ButtonStyle(
        visualDensity: VisualDensity.compact,
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 8),
        ),
        textStyle: WidgetStateProperty.all(
          theme.textTheme.labelLarge,
        ),
      ),
      showSelectedIcon: false,
    );
  }
}
