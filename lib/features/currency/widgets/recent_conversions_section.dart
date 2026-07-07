import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/number_formatter.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/empty_state.dart';
import 'package:convertiq/domain/entities/recent_conversion.dart';
import 'package:flutter/material.dart';

/// Displays a scrollable list of recent currency conversions.
class RecentConversionsSection extends StatelessWidget {
  const RecentConversionsSection({
    super.key,
    required this.conversions,
    required this.decimalPlaces,
    required this.onSelected,
    required this.onClear,
  });

  final List<RecentConversion> conversions;
  final int decimalPlaces;
  final ValueChanged<RecentConversion> onSelected;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Recent conversions',
                style: theme.textTheme.titleMedium,
              ),
            ),
            if (conversions.isNotEmpty)
              TextButton(
                onPressed: onClear,
                child: const Text('Clear'),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (conversions.isEmpty)
          AppCard(
            child: EmptyState(
              title: 'No recent conversions',
              message: 'Your conversion history will appear here.',
              icon: Icons.history_rounded,
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: conversions.take(5).length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final conversion = conversions[index];
              return _RecentConversionTile(
                conversion: conversion,
                decimalPlaces: decimalPlaces,
                onTap: () => onSelected(conversion),
              );
            },
          ),
      ],
    );
  }
}

class _RecentConversionTile extends StatelessWidget {
  const _RecentConversionTile({
    required this.conversion,
    required this.decimalPlaces,
    required this.onTap,
  });

  final RecentConversion conversion;
  final int decimalPlaces;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final amount = NumberFormatter.formatAmount(
      conversion.amount,
      decimalPlaces: decimalPlaces,
    );
    final converted = NumberFormatter.formatAmount(
      conversion.convertedAmount,
      decimalPlaces: decimalPlaces,
    );

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: 12,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.history_rounded,
              color: theme.colorScheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$amount ${conversion.fromCurrency} → '
                  '$converted ${conversion.toCurrency}',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  NumberFormatter.formatRelativeTime(conversion.convertedAt),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
