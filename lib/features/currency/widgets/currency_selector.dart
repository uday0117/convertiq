import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/domain/entities/currency.dart';
import 'package:convertiq/features/currency/widgets/currency_picker_sheet.dart';
import 'package:flutter/material.dart';

/// Tappable row for selecting a currency code and name.
class CurrencySelector extends StatelessWidget {
  const CurrencySelector({
    super.key,
    required this.label,
    required this.selectedCode,
    required this.currencies,
    required this.onSelected,
    this.enabled = true,
  });

  final String label;
  final String selectedCode;
  final List<Currency> currencies;
  final ValueChanged<String> onSelected;
  final bool enabled;

  Currency? get _selectedCurrency {
    for (final currency in currencies) {
      if (currency.code == selectedCode) return currency;
    }
    return null;
  }

  Future<void> _openPicker(BuildContext context) async {
    if (!enabled || currencies.isEmpty) return;

    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => CurrencyPickerSheet(
        title: label,
        currencies: currencies,
        selectedCode: selectedCode,
      ),
    );

    if (selected != null) {
      onSelected(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currency = _selectedCurrency;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Material(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
          child: InkWell(
            onTap: enabled ? () => _openPicker(context) : null,
            borderRadius:
                BorderRadius.circular(AppConstants.defaultBorderRadius),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
                vertical: 14,
              ),
              child: Row(
                children: [
                  _CurrencyBadge(code: selectedCode),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      currency?.name ?? selectedCode,
                      style: theme.textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    Icons.expand_more_rounded,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CurrencyBadge extends StatelessWidget {
  const _CurrencyBadge({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        code,
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
