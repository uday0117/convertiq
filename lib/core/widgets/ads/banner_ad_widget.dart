import 'package:convertiq/core/config/ad_constants.dart';
import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/services/premium_service.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Adaptive banner ad anchored to the bottom of a screen.
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  var _isLoaded = false;
  var _loadFailed = false;
  var _loadAttempted = false;
  static const _tag = 'BannerAdWidget';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loadAttempted) {
      _loadAttempted = true;
      _loadAd();
    }
  }

  Future<void> _loadAd() async {
    final premiumService = Get.isRegistered<PremiumService>()
        ? Get.find<PremiumService>()
        : null;

    if (premiumService != null && !premiumService.shouldShowAds) return;

    final width = MediaQuery.sizeOf(context).width.truncate();
    final size = await AdSize.getLargeAnchoredAdaptiveBannerAdSize(width);
    if (!mounted || size == null) return;

    _bannerAd = BannerAd(
      adUnitId: AdConstants.banner,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted) setState(() => _isLoaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          _bannerAd = null;
          AppLogger.warning('Banner failed: ${error.message}', tag: _tag);
          if (mounted) setState(() => _loadFailed = true);
        },
        onAdImpression: (_) {
          if (Get.isRegistered<AnalyticsService>()) {
            Get.find<AnalyticsService>().logAdImpression('banner');
          }
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Get.isRegistered<PremiumService>()) {
      return Obx(() {
        if (!Get.find<PremiumService>().shouldShowAds) {
          return const SizedBox.shrink();
        }
        return _buildBanner();
      });
    }

    return _buildBanner();
  }

  Widget _buildBanner() {
    final ad = _bannerAd;
    if (_loadFailed || (!_isLoaded && ad == null)) {
      return const SizedBox.shrink();
    }

    if (!_isLoaded || ad == null) {
      return const SizedBox(height: 50);
    }

    return SizedBox(
      width: ad.size.width.toDouble(),
      height: ad.size.height.toDouble(),
      child: AdWidget(ad: ad),
    );
  }
}
