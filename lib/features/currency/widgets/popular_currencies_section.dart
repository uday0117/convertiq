import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/features/currency/widgets/currency_flag.dart';
import 'package:flutter/material.dart';

/// Quick-pick chips for popular currency pairs.
class PopularCurrenciesSection extends StatelessWidget {
  const PopularCurrenciesSection({
    super.key,
    required this.fromCurrency,
    required this.toCurrency,
    required this.onSelected,
  });

  final String fromCurrency;
  final String toCurrency;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.popularCurrencies,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final code in AppConstants.popularCurrencyCodes)
              _PopularChip(
                code: code,
                isFrom: code == fromCurrency,
                isTo: code == toCurrency,
                onTap: () => onSelected(code),
              ),
          ],
        ),
      ],
    );
  }
}

class _PopularChip extends StatelessWidget {
  const _PopularChip({
    required this.code,
    required this.isFrom,
    required this.isTo,
    required this.onTap,
  });

  final String code;
  final bool isFrom;
  final bool isTo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isActive = isFrom || isTo;

    return FilterChip(
      selected: isActive,
      showCheckmark: false,
      avatar: CurrencyFlag(currencyCode: code, size: 24, selected: isActive),
      label: Text(code),
      labelStyle: theme.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      selectedColor: theme.colorScheme.primaryContainer,
      onSelected: (_) => onTap(),
    );
  }
}
