import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/services/ad_service.dart';
import 'package:convertiq/core/services/premium_service.dart';
import 'package:convertiq/core/constants/locale_options.dart';
import 'package:convertiq/core/constants/settings_constants.dart';
import 'package:convertiq/core/controllers/app_settings_controller.dart';
import 'package:convertiq/core/utils/theme_mode_mapper.dart';
import 'package:convertiq/domain/entities/app_settings.dart';
import 'package:convertiq/domain/entities/currency.dart';
import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/features/currency/controllers/currency_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller for the settings screen.
class SettingsController extends GetxController {
  SettingsController(
    this._appSettingsController,
    this._currencyRepository,
  );

  final AppSettingsController _appSettingsController;
  final CurrencyRepository _currencyRepository;

  final RxList<Currency> currencies = <Currency>[].obs;
  final RxBool isSaving = false.obs;
  final RxBool isLoadingRewarded = false.obs;

  PremiumService? get _premiumService =>
      Get.isRegistered<PremiumService>() ? Get.find<PremiumService>() : null;

  AdService? get _adService =>
      Get.isRegistered<AdService>() ? Get.find<AdService>() : null;

  AnalyticsService? get _analytics =>
      Get.isRegistered<AnalyticsService>() ? Get.find<AnalyticsService>() : null;

  bool get isPremiumActive => _premiumService?.isPremiumActive.value ?? false;

  Rxn<AppSettings> get settings => _appSettingsController.settings;

  ThemeMode get selectedThemeMode => _appSettingsController.themeMode.value;

  @override
  void onReady() {
    super.onReady();
    loadCurrencies();
  }

  Future<void> loadCurrencies() async {
    try {
      currencies.assignAll(await _currencyRepository.getCurrencies());
    } catch (_) {
      // Currency list is optional for settings; picker falls back to code.
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final current = settings.value;
    if (current == null) return;
    await _update(
      current.copyWith(themeMode: ThemeModeMapper.toStorageKey(mode)),
      settingKey: 'theme_mode',
    );
  }

  Future<void> setDefaultCurrency(String code) async {
    final current = settings.value;
    if (current == null) return;
    await _update(
      current.copyWith(defaultBaseCurrency: code.toUpperCase()),
      settingKey: 'default_currency',
    );
  }

  Future<void> setDecimalPlaces(int places) async {
    final current = settings.value;
    if (current == null) return;
    await _update(
      current.copyWith(decimalPlaces: places),
      settingKey: 'decimal_places',
    );
  }

  Future<void> setRefreshIntervalMinutes(int minutes) async {
    final current = settings.value;
    if (current == null) return;
    await _update(
      current.copyWith(refreshIntervalMinutes: minutes),
      settingKey: 'refresh_interval',
    );
  }

  Future<void> setLocale(String localeKey) async {
    await _appSettingsController.updateLocale(localeKey);
    await _analytics?.logSettingsChanged('locale');
  }

  String get selectedLocaleKey =>
      settings.value?.locale ?? AppLocaleOptions.systemKey;

  Future<void> watchAdForPremium() async {
    final adService = _adService;
    final premiumService = _premiumService;
    if (adService == null || premiumService == null) {
      Get.snackbar(
        'Unavailable',
        'Rewarded ads are not ready yet. Please try again shortly.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoadingRewarded.value = true;
    try {
      final rewarded = await adService.showRewardedPremium(
        onRewardGranted: premiumService.grantRewardedPremium,
      );

      if (rewarded) {
        Get.snackbar(
          'Premium unlocked',
          'Enjoy 24 hours of ad-free Convertiq.',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        Get.snackbar(
          'Ad not completed',
          'Watch the full ad to unlock ad-free mode.',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } finally {
      isLoadingRewarded.value = false;
    }
  }

  String refreshIntervalLabel(int minutes) {
    for (final option in SettingsConstants.refreshIntervalOptions) {
      if (option.minutes == minutes) return option.label;
    }
    return '$minutes minutes';
  }

  Currency? currencyFor(String code) {
    return currencies.firstWhereOrNull(
      (currency) => currency.code == code.toUpperCase(),
    );
  }

  Future<void> _update(
    AppSettings updated, {
    String? settingKey,
  }) async {
    if (isSaving.value) return;

    isSaving.value = true;
    try {
      await _appSettingsController.updateSettings(updated);
      _syncLiveConverter(updated);
      if (settingKey != null) {
        await _analytics?.logSettingsChanged(settingKey);
      }
    } finally {
      isSaving.value = false;
    }
  }

  void _syncLiveConverter(AppSettings updated) {
    if (!Get.isRegistered<CurrencyController>()) return;

    final controller = Get.find<CurrencyController>();
    controller.applySettings(updated);
  }
}
