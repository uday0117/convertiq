import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/utils/number_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Bottom sheet to calculate tip and split a bill across currencies.
class TipSplitSheet extends StatefulWidget {
  const TipSplitSheet({
    super.key,
    required this.billAmount,
    required this.fromCurrency,
    required this.toCurrency,
    required this.exchangeRate,
    required this.decimalPlaces,
  });

  final double billAmount;
  final String fromCurrency;
  final String toCurrency;
  final double exchangeRate;
  final int decimalPlaces;

  static Future<void> show(
    BuildContext context, {
    required double billAmount,
    required String fromCurrency,
    required String toCurrency,
    required double exchangeRate,
    required int decimalPlaces,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => TipSplitSheet(
        billAmount: billAmount,
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        exchangeRate: exchangeRate,
        decimalPlaces: decimalPlaces,
      ),
    );
  }

  @override
  State<TipSplitSheet> createState() => _TipSplitSheetState();
}

class _TipSplitSheetState extends State<TipSplitSheet> {
  static const _tipOptions = [0, 5, 10, 15, 18, 20, 25];

  late final TextEditingController _billController = TextEditingController(
    text: _plainAmount(widget.billAmount),
  );

  int _tipPercent = 15;
  int _splitCount = 1;

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  double? get _bill {
    final text = _billController.text.trim();
    if (text.isEmpty) return null;
    return double.tryParse(text);
  }

  double get _tipAmount {
    final bill = _bill ?? 0;
    return bill * _tipPercent / 100;
  }

  double get _total => (_bill ?? 0) + _tipAmount;

  double get _perPerson => _splitCount > 0 ? _total / _splitCount : _total;

  double _convert(double amount) => amount * widget.exchangeRate;

  String _format(double value) {
    return NumberFormatter.formatAmount(value, decimalPlaces: widget.decimalPlaces);
  }

  static String _plainAmount(double value) {
    if (value == value.roundToDouble()) return value.round().toString();
    return value.toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppConstants.defaultPadding,
        0,
        AppConstants.defaultPadding,
        AppConstants.defaultPadding + bottomInset,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.tipSplitTitle, style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            TextField(
              controller: _billController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
              ],
              decoration: InputDecoration(
                labelText: l10n.billAmount,
                suffixText: widget.fromCurrency,
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            Text(l10n.tipPercent, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _tipOptions.map((percent) {
                final selected = _tipPercent == percent;
                return ChoiceChip(
                  label: Text('$percent%'),
                  selected: selected,
                  onSelected: (_) => setState(() => _tipPercent = percent),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text(l10n.splitBetween, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton.filledTonal(
                  onPressed: _splitCount > 1
                      ? () => setState(() => _splitCount--)
                      : null,
                  icon: const Icon(Icons.remove_rounded),
                ),
                Expanded(
                  child: Text(
                    '$_splitCount ${l10n.people}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: _splitCount < 20
                      ? () => setState(() => _splitCount++)
                      : null,
                  icon: const Icon(Icons.add_rounded),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _ResultCard(
              label: l10n.tipAmount,
              fromValue: '${_format(_tipAmount)} ${widget.fromCurrency}',
              toValue: '${_format(_convert(_tipAmount))} ${widget.toCurrency}',
            ),
            const SizedBox(height: 10),
            _ResultCard(
              label: l10n.totalWithTip,
              fromValue: '${_format(_total)} ${widget.fromCurrency}',
              toValue: '${_format(_convert(_total))} ${widget.toCurrency}',
              highlighted: true,
            ),
            const SizedBox(height: 10),
            _ResultCard(
              label: l10n.perPerson,
              fromValue: '${_format(_perPerson)} ${widget.fromCurrency}',
              toValue: '${_format(_convert(_perPerson))} ${widget.toCurrency}',
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({
    required this.label,
    required this.fromValue,
    required this.toValue,
    this.highlighted = false,
  });

  final String label;
  final String fromValue;
  final String toValue;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: highlighted
            ? theme.colorScheme.primaryContainer
            : theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: highlighted
                  ? theme.colorScheme.onPrimaryContainer
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            fromValue,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: highlighted
                  ? theme.colorScheme.onPrimaryContainer
                  : null,
            ),
          ),
          Text(
            toValue,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: highlighted
                  ? theme.colorScheme.onPrimaryContainer
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
