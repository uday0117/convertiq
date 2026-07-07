import 'package:convertiq/core/constants/locale_options.dart';
import 'package:convertiq/core/utils/theme_mode_mapper.dart';
import 'package:convertiq/domain/entities/app_settings.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Global controller for persisted user settings and theme mode.
class AppSettingsController extends GetxController {
  AppSettingsController(this._preferencesRepository);

  final UserPreferencesRepository _preferencesRepository;

  final Rxn<AppSettings> settings = Rxn<AppSettings>();
  final Rx<ThemeMode> themeMode = ThemeMode.system.obs;
  final Rxn<Locale> locale = Rxn<Locale>();

  int get decimalPlaces => settings.value?.decimalPlaces ?? 2;

  bool get showOfflineIndicator =>
      settings.value?.showOfflineIndicator ?? true;

  Duration? get refreshInterval {
    final minutes = settings.value?.refreshIntervalMinutes ?? 0;
    if (minutes <= 0) return null;
    return Duration(minutes: minutes);
  }

  Future<void> initialize() async {
    final loaded = await _preferencesRepository.getAppSettings();
    _applySettings(loaded);
  }

  Future<void> updateSettings(AppSettings updated) async {
    await _preferencesRepository.updateAppSettings(updated);
    _applySettings(updated);
  }

  Future<void> updateThemeMode(ThemeMode mode) async {
    final current = settings.value;
    if (current == null) return;

    await updateSettings(
      current.copyWith(themeMode: ThemeModeMapper.toStorageKey(mode)),
    );
  }

  Future<void> updateLocale(String localeKey) async {
    final current = settings.value;
    if (current == null) return;

    await updateSettings(current.copyWith(locale: localeKey));
  }

  void _applySettings(AppSettings value) {
    settings.value = value;
    final mode = ThemeModeMapper.fromStorageKey(value.themeMode);
    themeMode.value = mode;
    Get.changeThemeMode(mode);

    final resolvedLocale = AppLocaleOptions.localeForKey(value.locale);
    locale.value = resolvedLocale;
    if (resolvedLocale != null) {
      Get.updateLocale(resolvedLocale);
    }
  }
}
