import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/shimmer_skeleton.dart';
import 'package:flutter/material.dart';

/// Skeleton placeholder for the currency converter screen.
class CurrencyViewSkeleton extends StatelessWidget {
  const CurrencyViewSkeleton({super.key});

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
                _block(height: 16, width: 120),
                const SizedBox(height: 12),
                _block(height: 48),
                const SizedBox(height: 20),
                _block(height: 16, width: 40),
                const SizedBox(height: 8),
                _block(height: 56),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Center(child: _block(height: 44, width: 44, radius: 22)),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _block(height: 16, width: 140),
                const SizedBox(height: 12),
                _block(height: 36, width: 200),
                const SizedBox(height: 20),
                _block(height: 16, width: 24),
                const SizedBox(height: 8),
                _block(height: 56),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _block(height: 48),
          const SizedBox(height: 24),
          _block(height: 20, width: 160),
          const SizedBox(height: 12),
          for (var i = 0; i < 3; i++) ...[
            AppCard(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
                vertical: 12,
              ),
              child: Row(
                children: [
                  _block(height: 40, width: 40, radius: 10),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _block(height: 14),
                        const SizedBox(height: 6),
                        _block(height: 12, width: 80),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  Widget _block({
    required double height,
    double? width,
    double radius = 8,
  }) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
