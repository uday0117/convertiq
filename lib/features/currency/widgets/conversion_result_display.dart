import 'package:convertiq/core/constants/app_constants.dart';
import 'package:flutter/material.dart';

/// Displays the converted amount with copy/share actions and metadata.
class ConversionResultDisplay extends StatelessWidget {
  const ConversionResultDisplay({
    super.key,
    required this.amount,
    required this.currencyCode,
    this.isLoading = false,
    this.exchangeRateLabel,
    this.lastUpdatedLabel,
    this.onCopy,
    this.onShare,
    this.canCopyOrShare = false,
  });

  final String amount;
  final String currencyCode;
  final bool isLoading;
  final String? exchangeRateLabel;
  final String? lastUpdatedLabel;
  final VoidCallback? onCopy;
  final VoidCallback? onShare;
  final bool canCopyOrShare;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Converted amount',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            if (canCopyOrShare) ...[
              IconButton(
                tooltip: 'Copy result',
                onPressed: onCopy,
                icon: const Icon(Icons.copy_rounded),
                visualDensity: VisualDensity.compact,
              ),
              IconButton(
                tooltip: 'Share result',
                onPressed: onShare,
                icon: const Icon(Icons.share_rounded),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: AnimatedSwitcher(
                duration: AppConstants.animationDuration,
                child: Text(
                  amount,
                  key: ValueKey('$amount-$currencyCode'),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                currencyCode,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSecondaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (isLoading) ...[
              const SizedBox(width: 12),
              SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ],
        ),
        if (exchangeRateLabel != null) ...[
          const SizedBox(height: 12),
          Text(
            exchangeRateLabel!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        if (lastUpdatedLabel != null) ...[
          const SizedBox(height: 4),
          Text(
            lastUpdatedLabel!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
        ],
      ],
    );
  }
}
