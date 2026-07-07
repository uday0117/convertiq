import 'package:convertiq/core/config/ad_constants.dart';
import 'package:convertiq/core/constants/hive_constants.dart';
import 'package:convertiq/core/database/hive_service.dart';
import 'package:get/get.dart';

/// Tracks temporary ad-free premium unlocked via rewarded ads.
class PremiumService extends GetxService {
  PremiumService(this._hiveService);

  final HiveService _hiveService;
  static const _premiumKey = 'premium_expires_at';

  final RxBool isPremiumActive = false.obs;

  Future<PremiumService> init() async {
    _refreshStatus();
    return this;
  }

  bool get shouldShowAds => !isPremiumActive.value;

  Future<void> grantRewardedPremium() async {
    final expiresAt = DateTime.now().add(AdConstants.rewardedPremiumDuration);
    await _hiveService.put(
      HiveConstants.appBox,
      _premiumKey,
      expiresAt.toIso8601String(),
    );
    _refreshStatus();
  }

  void _refreshStatus() {
    final raw = _hiveService.get(HiveConstants.appBox, _premiumKey);
    if (raw is! String) {
      isPremiumActive.value = false;
      return;
    }

    final expiresAt = DateTime.tryParse(raw);
    if (expiresAt == null || expiresAt.isBefore(DateTime.now())) {
      isPremiumActive.value = false;
      return;
    }

    isPremiumActive.value = true;
  }

  Duration? get remainingPremiumTime {
    final raw = _hiveService.get(HiveConstants.appBox, _premiumKey);
    if (raw is! String) return null;

    final expiresAt = DateTime.tryParse(raw);
    if (expiresAt == null || expiresAt.isBefore(DateTime.now())) return null;

    return expiresAt.difference(DateTime.now());
  }
}
