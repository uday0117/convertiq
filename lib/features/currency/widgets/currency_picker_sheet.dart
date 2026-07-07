import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/domain/entities/currency.dart';
import 'package:convertiq/features/currency/widgets/currency_flag.dart';
import 'package:flutter/material.dart';

/// Searchable bottom sheet for choosing a currency.
class CurrencyPickerSheet extends StatefulWidget {
  const CurrencyPickerSheet({
    super.key,
    required this.title,
    required this.currencies,
    required this.selectedCode,
    this.favoriteCodes = const [],
    this.onToggleFavorite,
  });

  final String title;
  final List<Currency> currencies;
  final String selectedCode;
  final List<String> favoriteCodes;
  final ValueChanged<String>? onToggleFavorite;

  @override
  State<CurrencyPickerSheet> createState() => _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends State<CurrencyPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Currency> get _filteredCurrencies {
    if (_query.isEmpty) return widget.currencies;

    final normalizedQuery = _query.toLowerCase();
    return widget.currencies.where((currency) {
      return currency.code.toLowerCase().contains(normalizedQuery) ||
          currency.name.toLowerCase().contains(normalizedQuery);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final filtered = _filteredCurrencies;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Column(
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: l10n.searchCurrency,
                      prefixIcon: const Icon(Icons.search_rounded),
                    ),
                    onChanged: (value) => setState(() => _query = value.trim()),
                  ),
                ],
              ),
            ),
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Text(
                        l10n.noCurrenciesFound,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.separated(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.defaultPadding,
                      ),
                      itemCount: filtered.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 4),
                      itemBuilder: (context, index) {
                        final currency = filtered[index];
                        final isSelected =
                            currency.code == widget.selectedCode;

                        return Material(
                          color: isSelected
                              ? theme.colorScheme.primaryContainer
                                  .withValues(alpha: 0.35)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            leading: CurrencyFlag(
                              currencyCode: currency.code,
                              size: 40,
                              selected: isSelected,
                            ),
                            title: Text(
                              currency.code,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            subtitle: Text(
                              currency.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (widget.onToggleFavorite != null)
                                  IconButton(
                                    icon: Icon(
                                      widget.favoriteCodes.contains(currency.code)
                                          ? Icons.star_rounded
                                          : Icons.star_outline_rounded,
                                      color: widget.favoriteCodes
                                              .contains(currency.code)
                                          ? theme.colorScheme.primary
                                          : theme.colorScheme.outline,
                                    ),
                                    onPressed: () =>
                                        widget.onToggleFavorite!(currency.code),
                                  ),
                                if (isSelected)
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: theme.colorScheme.primary,
                                  ),
                              ],
                            ),
                            onTap: () =>
                                Navigator.of(context).pop(currency.code),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
