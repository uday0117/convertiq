/// User-facing settings options.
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
  static const String termsTitle = 'Terms of Service';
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
