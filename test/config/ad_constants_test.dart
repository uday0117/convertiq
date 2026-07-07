import 'package:convertiq/core/config/ad_constants.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('AdConstants uses provided production unit IDs', () {
    expect(AdConstants.appId, 'ca-app-pub-1451522103593938~3331415507');
    expect(AdConstants.banner, 'ca-app-pub-1451522103593938/4376903866');
    expect(AdConstants.interstitial, 'ca-app-pub-1451522103593938/9513680473');
    expect(AdConstants.nativeHome, 'ca-app-pub-1451522103593938/8388301060');
    expect(
      AdConstants.rewardedPremium,
      'ca-app-pub-1451522103593938/1635190459',
    );
  });

  test('AdConstants defines sensible cooldown and premium duration', () {
    expect(AdConstants.interstitialCooldown.inMinutes, 3);
    expect(AdConstants.rewardedPremiumDuration.inHours, 24);
  });
}
