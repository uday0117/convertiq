import 'package:convertiq/core/config/ad_constants.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/services/premium_service.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Native advanced ad styled for the home converter screen.
class NativeAdHomeWidget extends StatefulWidget {
  const NativeAdHomeWidget({super.key});

  @override
  State<NativeAdHomeWidget> createState() => _NativeAdHomeWidgetState();
}

class _NativeAdHomeWidgetState extends State<NativeAdHomeWidget> {
  NativeAd? _nativeAd;
  var _isLoaded = false;
  var _loadAttempted = false;
  static const _tag = 'NativeAdHomeWidget';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loadAttempted) {
      _loadAttempted = true;
      _loadAd();
    }
  }

  void _loadAd() {
    final premiumService = Get.isRegistered<PremiumService>()
        ? Get.find<PremiumService>()
        : null;

    if (premiumService != null && !premiumService.shouldShowAds) return;

    final theme = Theme.of(context);

    _nativeAd = NativeAd(
      adUnitId: AdConstants.nativeHome,
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          if (mounted) setState(() => _isLoaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          AppLogger.warning('Native ad failed: ${error.message}', tag: _tag);
        },
        onAdImpression: (_) {
          if (Get.isRegistered<AnalyticsService>()) {
            Get.find<AnalyticsService>().logAdImpression('native_home');
          }
        },
      ),
      request: const AdRequest(),
      nativeTemplateStyle: NativeTemplateStyle(
        templateType: TemplateType.medium,
        cornerRadius: AppConstants.defaultBorderRadius,
        mainBackgroundColor: theme.colorScheme.surface,
        callToActionTextStyle: NativeTemplateTextStyle(
          textColor: theme.colorScheme.onPrimary,
          backgroundColor: theme.colorScheme.primary,
          style: NativeTemplateFontStyle.bold,
          size: 14,
        ),
        primaryTextStyle: NativeTemplateTextStyle(
          textColor: theme.colorScheme.onSurface,
          style: NativeTemplateFontStyle.bold,
          size: 16,
        ),
        secondaryTextStyle: NativeTemplateTextStyle(
          textColor: theme.colorScheme.onSurfaceVariant,
          style: NativeTemplateFontStyle.normal,
          size: 14,
        ),
        tertiaryTextStyle: NativeTemplateTextStyle(
          textColor: theme.colorScheme.onSurfaceVariant,
          style: NativeTemplateFontStyle.normal,
          size: 12,
        ),
      ),
    )..load();
  }

  @override
  void dispose() {
    _nativeAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Get.isRegistered<PremiumService>()) {
      return Obx(() {
        if (!Get.find<PremiumService>().shouldShowAds) {
          return const SizedBox.shrink();
        }
        return _buildNativeAd();
      });
    }

    return _buildNativeAd();
  }

  Widget _buildNativeAd() {
    final ad = _nativeAd;
    if (!_isLoaded || ad == null) {
      return const SizedBox.shrink();
    }

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 90, maxHeight: 320),
      child: AdWidget(ad: ad),
    );
  }
}
