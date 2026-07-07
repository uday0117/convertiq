import 'package:convertiq/core/utils/currency_country_mapper.dart';
import 'package:flutter/material.dart';

/// Circular country flag for a currency code.
class CurrencyFlag extends StatelessWidget {
  const CurrencyFlag({
    super.key,
    required this.currencyCode,
    this.size = 40,
    this.selected = false,
  });

  final String currencyCode;
  final double size;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final emoji = CurrencyCountryMapper.flagEmojiFor(currencyCode);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected
            ? theme.colorScheme.primaryContainer
            : theme.colorScheme.surfaceContainerHighest,
        border: Border.all(
          color: selected
              ? theme.colorScheme.primary.withValues(alpha: 0.35)
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        emoji,
        style: TextStyle(fontSize: size * 0.52),
      ),
    );
  }
}
