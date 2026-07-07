import 'package:convertiq/core/constants/hive_constants.dart';
import 'package:convertiq/core/database/hive_service.dart';
import 'package:convertiq/core/services/premium_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockHiveService extends Mock implements HiveService {}

void main() {
  late _MockHiveService hiveService;
  late PremiumService premiumService;

  setUp(() {
    hiveService = _MockHiveService();
    premiumService = PremiumService(hiveService);
  });

  test('isPremiumActive is false when no expiry is stored', () async {
    when(() => hiveService.get(HiveConstants.appBox, any()))
        .thenReturn(null);

    await premiumService.init();

    expect(premiumService.isPremiumActive.value, isFalse);
    expect(premiumService.shouldShowAds, isTrue);
  });

  test('grantRewardedPremium stores expiry and activates premium', () async {
    when(() => hiveService.get(HiveConstants.appBox, any()))
        .thenReturn(null);
    when(
      () => hiveService.put(
        HiveConstants.appBox,
        any(),
        any(),
      ),
    ).thenAnswer((_) async {});

    await premiumService.init();
    await premiumService.grantRewardedPremium();

    final captured = verify(
      () => hiveService.put(
        HiveConstants.appBox,
        'premium_expires_at',
        captureAny(),
      ),
    ).captured.single as String;

    final expiresAt = DateTime.parse(captured);
    final remaining = expiresAt.difference(DateTime.now());
    expect(remaining.inMinutes, greaterThan(23 * 60));
  });

  test('isPremiumActive is true for future expiry', () async {
    final future = DateTime.now().add(const Duration(hours: 2)).toIso8601String();
    when(() => hiveService.get(HiveConstants.appBox, any())).thenReturn(future);

    await premiumService.init();

    expect(premiumService.isPremiumActive.value, isTrue);
    expect(premiumService.shouldShowAds, isFalse);
    expect(premiumService.remainingPremiumTime, isNotNull);
  });
}
