import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:flutter/material.dart';

/// Slider to adjust the displayed exchange rate for real-world scenarios.
class RateAdjustmentCard extends StatelessWidget {
  const RateAdjustmentCard({
    super.key,
    required this.adjustmentPercent,
    required this.onChanged,
    this.enabled = true,
  });

  final double adjustmentPercent;
  final ValueChanged<double> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final sign = adjustmentPercent > 0 ? '+' : '';

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.tune_rounded,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.rateAdjustment,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (adjustmentPercent != 0)
                TextButton(
                  onPressed: enabled ? () => onChanged(0) : null,
                  child: Text(l10n.reset),
                ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$sign${adjustmentPercent.toStringAsFixed(1)}%',
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.rateAdjustmentHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          Slider(
            value: adjustmentPercent,
            min: -20,
            max: 20,
            divisions: 80,
            label: '$sign${adjustmentPercent.toStringAsFixed(1)}%',
            onChanged: enabled ? onChanged : null,
          ),
        ],
      ),
    );
  }
}
