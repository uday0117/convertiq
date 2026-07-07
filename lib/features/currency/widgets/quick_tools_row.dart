import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/widgets/app_button.dart';
import 'package:flutter/material.dart';

/// Quick-access tools below the converter panel.
class QuickToolsRow extends StatelessWidget {
  const QuickToolsRow({
    super.key,
    required this.onTipSplit,
    required this.onRateAlerts,
    this.isEnabled = true,
  });

  final VoidCallback onTipSplit;
  final VoidCallback onRateAlerts;
  final bool isEnabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Row(
      children: [
        Expanded(
          child: AppButton(
            label: l10n.tipSplit,
            variant: AppButtonVariant.outlined,
            icon: Icons.restaurant_rounded,
            onPressed: onTipSplit,
            isEnabled: isEnabled,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AppButton(
            label: l10n.rateAlerts,
            variant: AppButtonVariant.outlined,
            icon: Icons.notifications_active_outlined,
            onPressed: onRateAlerts,
            isEnabled: isEnabled,
          ),
        ),
      ],
    );
  }
}
