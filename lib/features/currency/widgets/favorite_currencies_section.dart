import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/features/currency/widgets/currency_flag.dart';
import 'package:flutter/material.dart';

/// Horizontal scroll of favorite currencies for quick selection.
class FavoriteCurrenciesSection extends StatelessWidget {
  const FavoriteCurrenciesSection({
    super.key,
    required this.favorites,
    required this.fromCurrency,
    required this.toCurrency,
    required this.onSelected,
  });

  final List<String> favorites;
  final String fromCurrency;
  final String toCurrency;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    if (favorites.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.favoriteCurrencies,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 88,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: favorites.length,
            separatorBuilder: (_, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final code = favorites[index];
              final isActive = code == fromCurrency || code == toCurrency;

              return _FavoriteChip(
                code: code,
                isActive: isActive,
                onTap: () => onSelected(code),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FavoriteChip extends StatelessWidget {
  const _FavoriteChip({
    required this.code,
    required this.isActive,
    required this.onTap,
  });

  final String code;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      margin: EdgeInsets.zero,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CurrencyFlag(
            currencyCode: code,
            size: 36,
            selected: isActive,
          ),
          const SizedBox(height: 6),
          Text(
            code,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: isActive
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
