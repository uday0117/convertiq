import 'package:convertiq/domain/entities/entity.dart';

/// User-configurable application settings persisted locally.
class AppSettings extends Entity {
  const AppSettings({
    required this.defaultBaseCurrency,
    required this.defaultTargetCurrency,
    required this.decimalPlaces,
    required this.showOfflineIndicator,
    required this.themeMode,
    required this.refreshIntervalMinutes,
  });

  final String defaultBaseCurrency;
  final String defaultTargetCurrency;
  final int decimalPlaces;
  final bool showOfflineIndicator;
  final String themeMode;
  final int refreshIntervalMinutes;

  AppSettings copyWith({
    String? defaultBaseCurrency,
    String? defaultTargetCurrency,
    int? decimalPlaces,
    bool? showOfflineIndicator,
    String? themeMode,
    int? refreshIntervalMinutes,
  }) {
    return AppSettings(
      defaultBaseCurrency: defaultBaseCurrency ?? this.defaultBaseCurrency,
      defaultTargetCurrency:
          defaultTargetCurrency ?? this.defaultTargetCurrency,
      decimalPlaces: decimalPlaces ?? this.decimalPlaces,
      showOfflineIndicator:
          showOfflineIndicator ?? this.showOfflineIndicator,
      themeMode: themeMode ?? this.themeMode,
      refreshIntervalMinutes:
          refreshIntervalMinutes ?? this.refreshIntervalMinutes,
    );
  }
}
