import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/shimmer_skeleton.dart';
import 'package:flutter/material.dart';

/// Skeleton placeholder for the historical rates screen.
class HistoricalRatesSkeleton extends StatelessWidget {
  const HistoricalRatesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ShimmerSkeleton(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _block(height: 24, width: 180),
                const SizedBox(height: 8),
                _block(height: 16, width: 140),
                const SizedBox(height: 16),
                _block(height: 40),
              ],
            ),
          ),
          const SizedBox(height: 12),
          AppCard(
            padding: const EdgeInsets.all(16),
            child: _block(height: 220),
          ),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              children: [
                for (var i = 0; i < 4; i++) ...[
                  Row(
                    children: [
                      Expanded(child: _block(height: 14)),
                      const SizedBox(width: 16),
                      _block(height: 14, width: 72),
                    ],
                  ),
                  if (i < 3) const SizedBox(height: 16),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _block({required double height, double? width}) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
