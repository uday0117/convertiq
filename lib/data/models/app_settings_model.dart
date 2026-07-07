import 'package:convertiq/data/models/model.dart';
import 'package:convertiq/domain/entities/app_settings.dart';

class AppSettingsModel extends Model {
  const AppSettingsModel({
    required this.defaultBaseCurrency,
    required this.defaultTargetCurrency,
    required this.decimalPlaces,
    required this.showOfflineIndicator,
    required this.themeMode,
    required this.refreshIntervalMinutes,
  });

  factory AppSettingsModel.fromJson(Map<String, dynamic> json) {
    return AppSettingsModel(
      defaultBaseCurrency:
          json['default_base_currency'] as String? ?? defaults.defaultBaseCurrency,
      defaultTargetCurrency:
          json['default_target_currency'] as String? ??
              defaults.defaultTargetCurrency,
      decimalPlaces: json['decimal_places'] as int? ?? defaults.decimalPlaces,
      showOfflineIndicator:
          json['show_offline_indicator'] as bool? ??
              defaults.showOfflineIndicator,
      themeMode: json['theme_mode'] as String? ?? defaults.themeMode,
      refreshIntervalMinutes: json['refresh_interval_minutes'] as int? ??
          defaults.refreshIntervalMinutes,
    );
  }

  factory AppSettingsModel.fromEntity(AppSettings entity) {
    return AppSettingsModel(
      defaultBaseCurrency: entity.defaultBaseCurrency,
      defaultTargetCurrency: entity.defaultTargetCurrency,
      decimalPlaces: entity.decimalPlaces,
      showOfflineIndicator: entity.showOfflineIndicator,
      themeMode: entity.themeMode,
      refreshIntervalMinutes: entity.refreshIntervalMinutes,
    );
  }

  static const defaults = AppSettingsModel(
    defaultBaseCurrency: 'USD',
    defaultTargetCurrency: 'EUR',
    decimalPlaces: 2,
    showOfflineIndicator: true,
    themeMode: 'system',
    refreshIntervalMinutes: 0,
  );

  final String defaultBaseCurrency;
  final String defaultTargetCurrency;
  final int decimalPlaces;
  final bool showOfflineIndicator;
  final String themeMode;
  final int refreshIntervalMinutes;

  Map<String, dynamic> toJson() => {
        'default_base_currency': defaultBaseCurrency,
        'default_target_currency': defaultTargetCurrency,
        'decimal_places': decimalPlaces,
        'show_offline_indicator': showOfflineIndicator,
        'theme_mode': themeMode,
        'refresh_interval_minutes': refreshIntervalMinutes,
      };

  @override
  AppSettings toEntity() => AppSettings(
        defaultBaseCurrency: defaultBaseCurrency,
        defaultTargetCurrency: defaultTargetCurrency,
        decimalPlaces: decimalPlaces,
        showOfflineIndicator: showOfflineIndicator,
        themeMode: themeMode,
        refreshIntervalMinutes: refreshIntervalMinutes,
      );
}
