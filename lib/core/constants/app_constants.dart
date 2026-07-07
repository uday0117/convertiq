/// Application-wide constants.
abstract final class AppConstants {
  static const String appName = 'Convertiq';
  static const String appVersion = '1.0.0';

  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration debounceDuration = Duration(milliseconds: 500);

  static const double defaultPadding = 16;
  static const double defaultBorderRadius = 12;
  static const double defaultElevation = 2;

  /// Top currencies shown as quick-pick chips on the home screen.
  static const List<String> popularCurrencyCodes = [
    'USD',
    'EUR',
    'GBP',
    'JPY',
    'INR',
    'AUD',
    'CAD',
    'CHF',
  ];

  static const String shareAppMessage =
      'Check out Convertiq — a fast, beautiful currency converter with '
      'live rates and historical charts. Download it today!';

  static const String supportEmail = 'apps.uksolutions@gmail.com';

  static const String privacyPolicyUrl =
      'https://uday0117.github.io/convertiq/privacy_policy.html';

  static const String termsOfServiceUrl =
      'https://uday0117.github.io/convertiq/terms_and_conditions.html';
}
