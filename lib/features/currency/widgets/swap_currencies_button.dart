import 'package:convertiq/core/constants/app_constants.dart';
import 'package:flutter/material.dart';

/// Circular button that swaps the from and to currencies.
class SwapCurrenciesButton extends StatelessWidget {
  const SwapCurrenciesButton({
    super.key,
    required this.onPressed,
    this.enabled = true,
  });

  final VoidCallback onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Material(
        elevation: AppConstants.defaultElevation,
        color: theme.colorScheme.primaryContainer,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: enabled ? onPressed : null,
          customBorder: const CircleBorder(),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Icon(
              Icons.swap_vert_rounded,
              color: enabled
                  ? theme.colorScheme.onPrimaryContainer
                  : theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
