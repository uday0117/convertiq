import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/features/currency/models/multi_currency_result.dart';
import 'package:convertiq/features/currency/widgets/currency_flag.dart';
import 'package:flutter/material.dart';

/// Shows the current amount converted into all favorite currencies at once.
class MultiCurrencyBoard extends StatelessWidget {
  const MultiCurrencyBoard({
    super.key,
    required this.fromCurrency,
    required this.amountLabel,
    required this.results,
    required this.formatAmount,
    required this.onSelected,
  });

  final String fromCurrency;
  final String amountLabel;
  final List<MultiCurrencyResult> results;
  final String Function(double value) formatAmount;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    if (results.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.multiCurrencyCompare,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              amountLabel,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.multiCurrencyHint,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (var i = 0; i < results.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                _CompareRow(
                  result: results[i],
                  formatAmount: formatAmount,
                  onTap: () => onSelected(results[i].code),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _CompareRow extends StatelessWidget {
  const _CompareRow({
    required this.result,
    required this.formatAmount,
    required this.onTap,
  });

  final MultiCurrencyResult result;
  final String Function(double value) formatAmount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: 12,
        ),
        child: Row(
          children: [
            CurrencyFlag(currencyCode: result.code, size: 32),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                result.code,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              formatAmount(result.convertedAmount),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
