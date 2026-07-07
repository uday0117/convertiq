/// User-facing settings options and legal content.
abstract final class SettingsConstants {
  static const List<int> decimalPrecisionOptions = [0, 2, 4, 6];

  static const List<RefreshIntervalOption> refreshIntervalOptions = [
    RefreshIntervalOption(minutes: 0, label: 'Manual'),
    RefreshIntervalOption(minutes: 5, label: '5 minutes'),
    RefreshIntervalOption(minutes: 15, label: '15 minutes'),
    RefreshIntervalOption(minutes: 30, label: '30 minutes'),
    RefreshIntervalOption(minutes: 60, label: '1 hour'),
  ];

  static const String privacyPolicyTitle = 'Privacy Policy';
  static const String privacyPolicyBody = '''
Last updated: July 2026

Convertiq respects your privacy. This policy explains what information the app handles and how it is used.

Information We Collect
Convertiq stores preferences locally on your device, including your default currencies, theme choice, decimal precision, and refresh interval. Recent conversions and favorite currencies are also saved locally.

Exchange rate data is fetched from the Frankfurter public API. Requests may include currency codes you select but do not include personal identifiers.

How We Use Information
Local preferences are used to personalize your experience. Exchange rate requests are made solely to provide accurate conversions and historical charts.

Data Storage
All user preferences and cached exchange rates remain on your device unless you clear app data or uninstall the app.

Third-Party Services
Exchange rates are provided by the Frankfurter API (European Central Bank reference data). Their handling of request data is governed by their own policies.

Your Choices
You can reset preferences from the settings screen or by clearing app storage. No account is required to use Convertiq.

Contact
Questions about this policy can be sent to support@convertiq.com.
''';

  static const String termsTitle = 'Terms of Service';
  static const String termsBody = '''
Last updated: July 2026

By using Convertiq, you agree to these terms.

Use of the App
Convertiq provides currency conversion and historical exchange rate information for personal and informational use. You are responsible for verifying rates before making financial decisions.

Accuracy
Exchange rates are sourced from third-party providers and may be delayed or unavailable. Convertiq does not guarantee the accuracy, completeness, or timeliness of any rate displayed.

Acceptable Use
You agree not to misuse the app, attempt to disrupt its services, or use it in violation of applicable laws.

Intellectual Property
Convertiq and its branding remain the property of its developers. Third-party data remains subject to the respective provider terms.

Limitation of Liability
Convertiq is provided "as is" without warranties. We are not liable for losses arising from reliance on displayed exchange rates or app unavailability.

Changes
We may update these terms from time to time. Continued use of the app after changes constitutes acceptance of the revised terms.

Contact
For questions about these terms, contact support@convertiq.com.
''';

  static const String aboutTitle = 'About Convertiq';
  static const String aboutDescription = '''
Convertiq is a fast, offline-friendly currency converter built with Material 3 design principles.

Features include live conversions, historical rate charts, favorite currencies, and a built-in calculator — all with a focus on clarity and speed.

Exchange rate data is sourced from the Frankfurter API using European Central Bank reference rates.
''';
}

/// A selectable auto-refresh interval stored in minutes.
class RefreshIntervalOption {
  const RefreshIntervalOption({
    required this.minutes,
    required this.label,
  });

  final int minutes;
  final String label;

  Duration? get duration =>
      minutes > 0 ? Duration(minutes: minutes) : null;
}
