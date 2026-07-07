import 'package:convertiq/core/constants/app_constants.dart';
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
          _panel(),
          const SizedBox(height: 16),
          _block(height: 48),
          const SizedBox(height: 24),
          _block(height: 20, width: 160),
          const SizedBox(height: 12),
          for (var i = 0; i < 3; i++) ...[
            _block(height: 64, radius: 12),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  Widget _panel() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _block(height: 14, width: 40),
          const SizedBox(height: 10),
          _block(height: 52, radius: 14),
          const SizedBox(height: 12),
          _block(height: 36),
          const SizedBox(height: 16),
          Center(child: _block(height: 44, width: 44, radius: 22)),
          const SizedBox(height: 16),
          _block(height: 14, width: 24),
          const SizedBox(height: 10),
          _block(height: 52, radius: 14),
          const SizedBox(height: 12),
          _block(height: 36),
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
