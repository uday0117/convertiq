import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/domain/entities/currency.dart';
import 'package:convertiq/features/currency/widgets/currency_flag.dart';
import 'package:convertiq/features/currency/widgets/currency_picker_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Unified Wise-style converter card with flags, amount input, and result.
class ConverterPanel extends StatelessWidget {
  const ConverterPanel({
    super.key,
    required this.fromCurrencyCode,
    required this.toCurrencyCode,
    required this.currencies,
    required this.amountController,
    required this.convertedAmount,
    required this.isConverting,
    required this.enabled,
    this.exchangeRateLabel,
    this.lastUpdatedLabel,
    this.dayChangePercent,
    this.canCopyOrShare = false,
    this.onFromSelected,
    this.onToSelected,
    this.onSwap,
    this.onCalculatorTap,
    this.onCopy,
    this.onShare,
    this.favoriteCodes = const [],
    this.onToggleFavorite,
  });

  final String fromCurrencyCode;
  final String toCurrencyCode;
  final List<Currency> currencies;
  final TextEditingController amountController;
  final String convertedAmount;
  final bool isConverting;
  final bool enabled;
  final String? exchangeRateLabel;
  final String? lastUpdatedLabel;
  final double? dayChangePercent;
  final bool canCopyOrShare;
  final ValueChanged<String>? onFromSelected;
  final ValueChanged<String>? onToSelected;
  final VoidCallback? onSwap;
  final VoidCallback? onCalculatorTap;
  final VoidCallback? onCopy;
  final VoidCallback? onShare;
  final List<String> favoriteCodes;
  final ValueChanged<String>? onToggleFavorite;

  Currency? _currencyFor(String code) {
    for (final currency in currencies) {
      if (currency.code == code) return currency;
    }
    return null;
  }

  Future<void> _openPicker(
    BuildContext context, {
    required String title,
    required String selectedCode,
    required ValueChanged<String> onSelected,
  }) async {
    if (!enabled || currencies.isEmpty) return;

    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => CurrencyPickerSheet(
        title: title,
        currencies: currencies,
        selectedCode: selectedCode,
        favoriteCodes: favoriteCodes,
        onToggleFavorite: onToggleFavorite,
      ),
    );

    if (selected != null) onSelected(selected);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final fromCurrency = _currencyFor(fromCurrencyCode);
    final toCurrency = _currencyFor(toCurrencyCode);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary.withValues(alpha: 0.06),
            theme.colorScheme.secondary.withValues(alpha: 0.04),
            theme.colorScheme.surface,
          ],
        ),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _CurrencyRow(
              label: l10n.from,
              currencyCode: fromCurrencyCode,
              currencyName: fromCurrency?.name ?? fromCurrencyCode,
              enabled: enabled,
              onTap: () => _openPicker(
                context,
                title: l10n.from,
                selectedCode: fromCurrencyCode,
                onSelected: onFromSelected!,
              ),
              child: _AmountField(
                controller: amountController,
                enabled: enabled,
                hint: '0.00',
                onCalculatorTap: onCalculatorTap,
                calculatorLabel: l10n.calculator,
              ),
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                Divider(
                  height: 1,
                  thickness: 1,
                  color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                ),
                Material(
                  elevation: 4,
                  color: theme.colorScheme.primary,
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: enabled ? onSwap : null,
                    customBorder: const CircleBorder(),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Icon(
                        Icons.swap_vert_rounded,
                        color: theme.colorScheme.onPrimary,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            _CurrencyRow(
              label: l10n.to,
              currencyCode: toCurrencyCode,
              currencyName: toCurrency?.name ?? toCurrencyCode,
              enabled: enabled,
              onTap: () => _openPicker(
                context,
                title: l10n.to,
                selectedCode: toCurrencyCode,
                onSelected: onToSelected!,
              ),
              child: _ResultField(
                amount: convertedAmount,
                isLoading: isConverting,
                canCopyOrShare: canCopyOrShare,
                onCopy: onCopy,
                onShare: onShare,
                copyTooltip: l10n.copyResult,
                shareTooltip: l10n.shareResult,
              ),
            ),
            if (exchangeRateLabel != null || lastUpdatedLabel != null)
              Container(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        if (exchangeRateLabel != null) ...[
                          Icon(
                            Icons.trending_up_rounded,
                            size: 16,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              exchangeRateLabel!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                        if (dayChangePercent != null)
                          _DayChangeBadge(percent: dayChangePercent!),
                      ],
                    ),
                    if (lastUpdatedLabel != null) ...[
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          lastUpdatedLabel!,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.outline,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CurrencyRow extends StatelessWidget {
  const _CurrencyRow({
    required this.label,
    required this.currencyCode,
    required this.currencyName,
    required this.enabled,
    required this.onTap,
    required this.child,
  });

  final String label;
  final String currencyCode;
  final String currencyName;
  final bool enabled;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              letterSpacing: 0.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Material(
            color: theme.colorScheme.surface.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              onTap: enabled ? onTap : null,
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    CurrencyFlag(currencyCode: currencyCode, size: 36),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currencyCode,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            currencyName,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _AmountField extends StatelessWidget {
  const _AmountField({
    required this.controller,
    required this.enabled,
    required this.hint,
    this.onCalculatorTap,
    this.calculatorLabel,
  });

  final TextEditingController controller;
  final bool enabled;
  final String hint;
  final VoidCallback? onCalculatorTap;
  final String? calculatorLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            enabled: enabled,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
            ],
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
            decoration: InputDecoration(
              hintText: hint,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
              contentPadding: EdgeInsets.zero,
              isDense: true,
            ),
          ),
        ),
        if (onCalculatorTap != null && calculatorLabel != null)
          IconButton.filledTonal(
            onPressed: enabled ? onCalculatorTap : null,
            tooltip: calculatorLabel,
            icon: const Icon(Icons.calculate_outlined, size: 20),
            visualDensity: VisualDensity.compact,
          ),
      ],
    );
  }
}

class _ResultField extends StatelessWidget {
  const _ResultField({
    required this.amount,
    required this.isLoading,
    required this.canCopyOrShare,
    this.onCopy,
    this.onShare,
    this.copyTooltip,
    this.shareTooltip,
  });

  final String amount;
  final bool isLoading;
  final bool canCopyOrShare;
  final VoidCallback? onCopy;
  final VoidCallback? onShare;
  final String? copyTooltip;
  final String? shareTooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: AnimatedSwitcher(
            duration: AppConstants.animationDuration,
            child: Text(
              amount,
              key: ValueKey(amount),
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primary,
                height: 1.1,
              ),
            ),
          ),
        ),
        if (isLoading)
          SizedBox(
            height: 22,
            width: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: theme.colorScheme.primary,
            ),
          )
        else if (canCopyOrShare) ...[
          IconButton(
            onPressed: onCopy,
            tooltip: copyTooltip,
            icon: const Icon(Icons.copy_rounded, size: 20),
            visualDensity: VisualDensity.compact,
          ),
          IconButton(
            onPressed: onShare,
            tooltip: shareTooltip,
            icon: const Icon(Icons.ios_share_rounded, size: 20),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ],
    );
  }
}

class _DayChangeBadge extends StatelessWidget {
  const _DayChangeBadge({required this.percent});

  final double percent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isPositive = percent >= 0;
    final color = isPositive ? theme.colorScheme.tertiary : theme.colorScheme.error;
    final icon = isPositive
        ? Icons.arrow_upward_rounded
        : Icons.arrow_downward_rounded;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 2),
          Text(
            '${percent.abs().toStringAsFixed(2)}%',
            style: theme.textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
