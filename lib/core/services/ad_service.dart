import 'dart:async';

import 'package:convertiq/core/config/ad_constants.dart';
import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Manages AdMob interstitial and rewarded ad loading and display.
class AdService extends GetxService {
  AdService(this._analyticsService);

  final AnalyticsService _analyticsService;
  static const _tag = 'AdService';

  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;
  bool _isLoadingInterstitial = false;
  bool _isLoadingRewarded = false;
  DateTime? _lastInterstitialShownAt;

  final RxBool isInterstitialReady = false.obs;
  final RxBool isRewardedReady = false.obs;

  Future<AdService> init() async {
    await MobileAds.instance.initialize();
    _loadInterstitial();
    _loadRewarded();
    return this;
  }

  void _loadInterstitial() {
    if (_isLoadingInterstitial || _interstitialAd != null) return;
    _isLoadingInterstitial = true;

    InterstitialAd.load(
      adUnitId: AdConstants.interstitial,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isLoadingInterstitial = false;
          isInterstitialReady.value = true;
          _attachInterstitialCallbacks(ad);
        },
        onAdFailedToLoad: (error) {
          _isLoadingInterstitial = false;
          isInterstitialReady.value = false;
          AppLogger.warning(
            'Interstitial load failed: ${error.message}',
            tag: _tag,
          );
          Future.delayed(const Duration(seconds: 30), _loadInterstitial);
        },
      ),
    );
  }

  void _attachInterstitialCallbacks(InterstitialAd ad) {
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (_) {
        unawaited(_analyticsService.logAdImpression('interstitial'));
      },
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _interstitialAd = null;
        isInterstitialReady.value = false;
        _loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _interstitialAd = null;
        isInterstitialReady.value = false;
        _loadInterstitial();
      },
    );
  }

  void _loadRewarded() {
    if (_isLoadingRewarded || _rewardedAd != null) return;
    _isLoadingRewarded = true;

    RewardedAd.load(
      adUnitId: AdConstants.rewardedPremium,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isLoadingRewarded = false;
          isRewardedReady.value = true;
          _attachRewardedCallbacks(ad);
        },
        onAdFailedToLoad: (error) {
          _isLoadingRewarded = false;
          isRewardedReady.value = false;
          AppLogger.warning(
            'Rewarded load failed: ${error.message}',
            tag: _tag,
          );
          Future.delayed(const Duration(seconds: 30), _loadRewarded);
        },
      ),
    );
  }

  void _attachRewardedCallbacks(RewardedAd ad) {
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (_) {
        unawaited(_analyticsService.logAdImpression('rewarded'));
      },
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _rewardedAd = null;
        isRewardedReady.value = false;
        _loadRewarded();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _rewardedAd = null;
        isRewardedReady.value = false;
        _loadRewarded();
      },
    );
  }

  Future<bool> showInterstitialIfReady() async {
    if (kIsWeb) return false;

    final lastShown = _lastInterstitialShownAt;
    if (lastShown != null &&
        DateTime.now().difference(lastShown) < AdConstants.interstitialCooldown) {
      return false;
    }

    final ad = _interstitialAd;
    if (ad == null) {
      _loadInterstitial();
      return false;
    }

    _lastInterstitialShownAt = DateTime.now();
    await ad.show();
    return true;
  }

  Future<bool> showRewardedPremium({
    required Future<void> Function() onRewardGranted,
  }) async {
    if (kIsWeb) return false;

    final ad = _rewardedAd;
    if (ad == null) {
      _loadRewarded();
      return false;
    }

    var rewarded = false;

    await ad.show(
      onUserEarnedReward: (ad, reward) {
        rewarded = true;
      },
    );

    if (rewarded) {
      await onRewardGranted();
      unawaited(_analyticsService.logRewardedPremiumGranted());
    }

    return rewarded;
  }

  @override
  void onClose() {
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
    super.onClose();
  }
}
