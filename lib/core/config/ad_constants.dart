/// AdMob unit identifiers for Convertiq.
abstract final class AdConstants {
  static const String appId = 'ca-app-pub-1451522103593938~3331415507';

  static const String banner = 'ca-app-pub-1451522103593938/4376903866';
  static const String interstitial = 'ca-app-pub-1451522103593938/9513680473';
  static const String nativeHome = 'ca-app-pub-1451522103593938/8388301060';
  static const String rewardedPremium = 'ca-app-pub-1451522103593938/1635190459';

  /// Minimum interval between interstitial displays.
  static const Duration interstitialCooldown = Duration(minutes: 3);

  /// Ad-free duration granted after watching a rewarded ad.
  static const Duration rewardedPremiumDuration = Duration(hours: 24);
}
