import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/calculator_engine.dart';
import 'package:flutter/material.dart';

/// Modal bottom sheet with a responsive calculator keypad.
class CalculatorSheet extends StatefulWidget {
  const CalculatorSheet({
    super.key,
    this.initialValue,
  });

  final String? initialValue;

  static Future<double?> show(
    BuildContext context, {
    String? initialValue,
  }) {
    return showModalBottomSheet<double>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => CalculatorSheet(initialValue: initialValue),
    );
  }

  @override
  State<CalculatorSheet> createState() => _CalculatorSheetState();
}

class _CalculatorSheetState extends State<CalculatorSheet> {
  late final CalculatorEngine _engine = CalculatorEngine();

  @override
  void initState() {
    super.initState();
    final initial = widget.initialValue?.trim();
    if (initial != null && initial.isNotEmpty && initial != '0') {
      for (final char in initial.split('')) {
        if (char == '.') {
          _engine.inputDecimal();
        } else if (RegExp(r'^\d$').hasMatch(char)) {
          _engine.inputDigit(char);
        }
      }
    }
  }

  void _update(VoidCallback action) {
    setState(action);
  }

  void _apply() {
    final result = _engine.result;
    if (result == null) return;
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppConstants.defaultPadding,
        0,
        AppConstants.defaultPadding,
        AppConstants.defaultPadding + bottomInset,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Calculator',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.defaultPadding,
              vertical: 20,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius:
                  BorderRadius.circular(AppConstants.defaultBorderRadius),
            ),
            child: Text(
              _engine.display,
              textAlign: TextAlign.end,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final buttonSize = (constraints.maxWidth - 36) / 4;

              return Column(
                children: [
                  _CalculatorRow(
                    buttonSize: buttonSize,
                    children: [
                      _CalcButton(
                        label: 'C',
                        size: buttonSize,
                        onPressed: () => _update(_engine.clear),
                        foreground: theme.colorScheme.error,
                      ),
                      _CalcButton(
                        icon: Icons.backspace_outlined,
                        size: buttonSize,
                        onPressed: () => _update(_engine.backspace),
                      ),
                      _CalcButton(
                        label: '±',
                        size: buttonSize,
                        onPressed: () => _update(_engine.toggleSign),
                      ),
                      _CalcButton(
                        label: '÷',
                        size: buttonSize,
                        onPressed: () => _update(() => _engine.inputOperator('÷')),
                        isOperator: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _CalculatorRow(
                    buttonSize: buttonSize,
                    children: [
                      for (final digit in ['7', '8', '9'])
                        _CalcButton(
                          label: digit,
                          size: buttonSize,
                          onPressed: () => _update(() => _engine.inputDigit(digit)),
                        ),
                      _CalcButton(
                        label: '×',
                        size: buttonSize,
                        onPressed: () => _update(() => _engine.inputOperator('×')),
                        isOperator: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _CalculatorRow(
                    buttonSize: buttonSize,
                    children: [
                      for (final digit in ['4', '5', '6'])
                        _CalcButton(
                          label: digit,
                          size: buttonSize,
                          onPressed: () => _update(() => _engine.inputDigit(digit)),
                        ),
                      _CalcButton(
                        label: '-',
                        size: buttonSize,
                        onPressed: () => _update(() => _engine.inputOperator('-')),
                        isOperator: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _CalculatorRow(
                    buttonSize: buttonSize,
                    children: [
                      for (final digit in ['1', '2', '3'])
                        _CalcButton(
                          label: digit,
                          size: buttonSize,
                          onPressed: () => _update(() => _engine.inputDigit(digit)),
                        ),
                      _CalcButton(
                        label: '+',
                        size: buttonSize,
                        onPressed: () => _update(() => _engine.inputOperator('+')),
                        isOperator: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: _CalcButton(
                          label: '0',
                          size: buttonSize,
                          expanded: true,
                          onPressed: () => _update(() => _engine.inputDigit('0')),
                        ),
                      ),
                      const SizedBox(width: 12),
                      _CalcButton(
                        label: '.',
                        size: buttonSize,
                        onPressed: () => _update(_engine.inputDecimal),
                      ),
                      const SizedBox(width: 12),
                      _CalcButton(
                        label: '=',
                        size: buttonSize,
                        onPressed: () {
                          _update(_engine.calculate);
                          _apply();
                        },
                        isPrimary: true,
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _apply,
            child: const Text('Use amount'),
          ),
        ],
      ),
    );
  }
}

class _CalculatorRow extends StatelessWidget {
  const _CalculatorRow({
    required this.buttonSize,
    required this.children,
  });

  final double buttonSize;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(width: 12),
          children[i],
        ],
      ],
    );
  }
}

class _CalcButton extends StatelessWidget {
  const _CalcButton({
    this.label,
    this.icon,
    required this.size,
    required this.onPressed,
    this.isOperator = false,
    this.isPrimary = false,
    this.expanded = false,
    this.foreground,
  });

  final String? label;
  final IconData? icon;
  final double size;
  final VoidCallback onPressed;
  final bool isOperator;
  final bool isPrimary;
  final bool expanded;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final background = isPrimary
        ? theme.colorScheme.primary
        : isOperator
            ? theme.colorScheme.secondaryContainer
            : theme.colorScheme.surfaceContainerHighest;
    final textColor = isPrimary
        ? theme.colorScheme.onPrimary
        : foreground ??
            (isOperator
                ? theme.colorScheme.onSecondaryContainer
                : theme.colorScheme.onSurface);

    final child = icon != null
        ? Icon(icon, color: textColor)
        : Text(
            label ?? '',
            style: theme.textTheme.titleLarge?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          );

    final button = Material(
      color: background,
      borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        child: SizedBox(
          height: size.clamp(52, 72),
          width: expanded ? null : size.clamp(52, 72),
          child: Center(child: child),
        ),
      ),
    );

    return expanded ? Expanded(child: button) : button;
  }
}
