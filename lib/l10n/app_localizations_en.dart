// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Convertiq';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get amount => 'Amount';

  @override
  String get calculator => 'Calculator';

  @override
  String get convertedAmount => 'Converted amount';

  @override
  String get copyResult => 'Copy result';

  @override
  String get shareResult => 'Share result';

  @override
  String get searchCurrency => 'Search currency';

  @override
  String get noCurrenciesFound => 'No currencies found';

  @override
  String get recentConversions => 'Recent conversions';

  @override
  String get clear => 'Clear';

  @override
  String get noRecentConversions => 'No recent conversions';

  @override
  String get noRecentConversionsMessage =>
      'Your conversion history will appear here.';

  @override
  String get viewRateHistory => 'View rate history';

  @override
  String get settings => 'Settings';

  @override
  String get offlineMessage =>
      'You are offline. Showing cached rates when available.';

  @override
  String get conversionFailed => 'Conversion failed';

  @override
  String get tryAgain => 'Try again';

  @override
  String get retry => 'Retry';

  @override
  String get copied => 'Copied';

  @override
  String get unableToLoadCurrencies => 'Unable to load currencies';

  @override
  String exchangeRate(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String updatedAt(String date) {
    return 'Updated $date';
  }

  @override
  String get selectCurrency => 'Select currency';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';

  @override
  String get french => 'French';

  @override
  String get german => 'German';

  @override
  String get hindi => 'Hindi';

  @override
  String get arabic => 'Arabic';

  @override
  String get portuguese => 'Portuguese';

  @override
  String get japanese => 'Japanese';

  @override
  String shareViaApp(String appName) {
    return 'Via $appName';
  }

  @override
  String shareRateLine(String from, String rate, String to) {
    return 'Rate: 1 $from = $rate $to';
  }

  @override
  String shareUpdatedLine(String date) {
    return 'Updated: $date';
  }

  @override
  String get favoriteCurrencies => 'Favorites';

  @override
  String get multiCurrencyCompare => 'Quick compare';

  @override
  String get multiCurrencyHint => 'Same amount in your favorite currencies';

  @override
  String get popularCurrencies => 'Popular currencies';

  @override
  String get splashTagline =>
      'Fast, reliable currency conversion with live rates and charts';

  @override
  String get getStarted => 'Get started';

  @override
  String get splashFeatureLiveRates =>
      'Live exchange rates updated in real time';

  @override
  String get splashFeatureHistory => 'Historical charts and rate statistics';

  @override
  String get splashFeatureOffline => 'Works offline with cached rates';

  @override
  String get tipSplit => 'Tip & Split';

  @override
  String get tipSplitTitle => 'Tip & split bill';

  @override
  String get billAmount => 'Bill amount';

  @override
  String get tipPercent => 'Tip percentage';

  @override
  String get splitBetween => 'Split between';

  @override
  String get people => 'people';

  @override
  String get tipAmount => 'Tip amount';

  @override
  String get totalWithTip => 'Total with tip';

  @override
  String get perPerson => 'Per person';

  @override
  String get rateAdjustment => 'Rate adjustment';

  @override
  String get rateAdjustmentHint =>
      'Adjust for airport, hotel, or street exchange rates';

  @override
  String get reset => 'Reset';

  @override
  String get adjusted => 'adjusted';

  @override
  String get rateAlerts => 'Rate alerts';

  @override
  String get createRateAlert => 'Create alert';

  @override
  String currentRate(String rate) {
    return 'Current rate: $rate';
  }

  @override
  String get targetRate => 'Target rate';

  @override
  String get targetRateHint => 'Notify when 1 from currency equals this rate';

  @override
  String get alertWhenAbove => 'Above';

  @override
  String get alertWhenBelow => 'Below';

  @override
  String get createAlert => 'Create alert';

  @override
  String get activeAlerts => 'Active alerts';

  @override
  String get triggeredAlerts => 'Triggered alerts';

  @override
  String get noRateAlerts => 'No rate alerts';

  @override
  String get noRateAlertsMessage =>
      'Set a target rate and get notified when it is hit.';

  @override
  String alertAboveTarget(String rate) {
    return 'Alert when rate ≥ $rate';
  }

  @override
  String alertBelowTarget(String rate) {
    return 'Alert when rate ≤ $rate';
  }

  @override
  String get deleteAlert => 'Delete alert';

  @override
  String get homeWidget => 'Home screen widget';

  @override
  String get homeWidgetHint =>
      'Add Convertiq widget from your launcher to see live rates';
}
