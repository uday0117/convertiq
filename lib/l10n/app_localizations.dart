import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Convertiq'**
  String get appName;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @calculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get calculator;

  /// No description provided for @convertedAmount.
  ///
  /// In en, this message translates to:
  /// **'Converted amount'**
  String get convertedAmount;

  /// No description provided for @copyResult.
  ///
  /// In en, this message translates to:
  /// **'Copy result'**
  String get copyResult;

  /// No description provided for @shareResult.
  ///
  /// In en, this message translates to:
  /// **'Share result'**
  String get shareResult;

  /// No description provided for @searchCurrency.
  ///
  /// In en, this message translates to:
  /// **'Search currency'**
  String get searchCurrency;

  /// No description provided for @noCurrenciesFound.
  ///
  /// In en, this message translates to:
  /// **'No currencies found'**
  String get noCurrenciesFound;

  /// No description provided for @recentConversions.
  ///
  /// In en, this message translates to:
  /// **'Recent conversions'**
  String get recentConversions;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @noRecentConversions.
  ///
  /// In en, this message translates to:
  /// **'No recent conversions'**
  String get noRecentConversions;

  /// No description provided for @noRecentConversionsMessage.
  ///
  /// In en, this message translates to:
  /// **'Your conversion history will appear here.'**
  String get noRecentConversionsMessage;

  /// No description provided for @viewRateHistory.
  ///
  /// In en, this message translates to:
  /// **'View rate history'**
  String get viewRateHistory;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @offlineMessage.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Showing cached rates when available.'**
  String get offlineMessage;

  /// No description provided for @conversionFailed.
  ///
  /// In en, this message translates to:
  /// **'Conversion failed'**
  String get conversionFailed;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @unableToLoadCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Unable to load currencies'**
  String get unableToLoadCurrencies;

  /// No description provided for @exchangeRate.
  ///
  /// In en, this message translates to:
  /// **'1 {from} = {rate} {to}'**
  String exchangeRate(String from, String rate, String to);

  /// No description provided for @updatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated {date}'**
  String updatedAt(String date);

  /// No description provided for @selectCurrency.
  ///
  /// In en, this message translates to:
  /// **'Select currency'**
  String get selectCurrency;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @portuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese'**
  String get portuguese;

  /// No description provided for @japanese.
  ///
  /// In en, this message translates to:
  /// **'Japanese'**
  String get japanese;

  /// No description provided for @shareViaApp.
  ///
  /// In en, this message translates to:
  /// **'Via {appName}'**
  String shareViaApp(String appName);

  /// No description provided for @shareRateLine.
  ///
  /// In en, this message translates to:
  /// **'Rate: 1 {from} = {rate} {to}'**
  String shareRateLine(String from, String rate, String to);

  /// No description provided for @shareUpdatedLine.
  ///
  /// In en, this message translates to:
  /// **'Updated: {date}'**
  String shareUpdatedLine(String date);

  /// No description provided for @favoriteCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoriteCurrencies;

  /// No description provided for @multiCurrencyCompare.
  ///
  /// In en, this message translates to:
  /// **'Quick compare'**
  String get multiCurrencyCompare;

  /// No description provided for @multiCurrencyHint.
  ///
  /// In en, this message translates to:
  /// **'Same amount in your favorite currencies'**
  String get multiCurrencyHint;

  /// No description provided for @popularCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Popular currencies'**
  String get popularCurrencies;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Fast, reliable currency conversion with live rates and charts'**
  String get splashTagline;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @splashFeatureLiveRates.
  ///
  /// In en, this message translates to:
  /// **'Live exchange rates updated in real time'**
  String get splashFeatureLiveRates;

  /// No description provided for @splashFeatureHistory.
  ///
  /// In en, this message translates to:
  /// **'Historical charts and rate statistics'**
  String get splashFeatureHistory;

  /// No description provided for @splashFeatureOffline.
  ///
  /// In en, this message translates to:
  /// **'Works offline with cached rates'**
  String get splashFeatureOffline;

  /// No description provided for @tipSplit.
  ///
  /// In en, this message translates to:
  /// **'Tip & Split'**
  String get tipSplit;

  /// No description provided for @tipSplitTitle.
  ///
  /// In en, this message translates to:
  /// **'Tip & split bill'**
  String get tipSplitTitle;

  /// No description provided for @billAmount.
  ///
  /// In en, this message translates to:
  /// **'Bill amount'**
  String get billAmount;

  /// No description provided for @tipPercent.
  ///
  /// In en, this message translates to:
  /// **'Tip percentage'**
  String get tipPercent;

  /// No description provided for @splitBetween.
  ///
  /// In en, this message translates to:
  /// **'Split between'**
  String get splitBetween;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'people'**
  String get people;

  /// No description provided for @tipAmount.
  ///
  /// In en, this message translates to:
  /// **'Tip amount'**
  String get tipAmount;

  /// No description provided for @totalWithTip.
  ///
  /// In en, this message translates to:
  /// **'Total with tip'**
  String get totalWithTip;

  /// No description provided for @perPerson.
  ///
  /// In en, this message translates to:
  /// **'Per person'**
  String get perPerson;

  /// No description provided for @rateAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Rate adjustment'**
  String get rateAdjustment;

  /// No description provided for @rateAdjustmentHint.
  ///
  /// In en, this message translates to:
  /// **'Adjust for airport, hotel, or street exchange rates'**
  String get rateAdjustmentHint;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @adjusted.
  ///
  /// In en, this message translates to:
  /// **'adjusted'**
  String get adjusted;

  /// No description provided for @rateAlerts.
  ///
  /// In en, this message translates to:
  /// **'Rate alerts'**
  String get rateAlerts;

  /// No description provided for @createRateAlert.
  ///
  /// In en, this message translates to:
  /// **'Create alert'**
  String get createRateAlert;

  /// No description provided for @currentRate.
  ///
  /// In en, this message translates to:
  /// **'Current rate: {rate}'**
  String currentRate(String rate);

  /// No description provided for @targetRate.
  ///
  /// In en, this message translates to:
  /// **'Target rate'**
  String get targetRate;

  /// No description provided for @targetRateHint.
  ///
  /// In en, this message translates to:
  /// **'Notify when 1 from currency equals this rate'**
  String get targetRateHint;

  /// No description provided for @alertWhenAbove.
  ///
  /// In en, this message translates to:
  /// **'Above'**
  String get alertWhenAbove;

  /// No description provided for @alertWhenBelow.
  ///
  /// In en, this message translates to:
  /// **'Below'**
  String get alertWhenBelow;

  /// No description provided for @createAlert.
  ///
  /// In en, this message translates to:
  /// **'Create alert'**
  String get createAlert;

  /// No description provided for @activeAlerts.
  ///
  /// In en, this message translates to:
  /// **'Active alerts'**
  String get activeAlerts;

  /// No description provided for @triggeredAlerts.
  ///
  /// In en, this message translates to:
  /// **'Triggered alerts'**
  String get triggeredAlerts;

  /// No description provided for @noRateAlerts.
  ///
  /// In en, this message translates to:
  /// **'No rate alerts'**
  String get noRateAlerts;

  /// No description provided for @noRateAlertsMessage.
  ///
  /// In en, this message translates to:
  /// **'Set a target rate and get notified when it is hit.'**
  String get noRateAlertsMessage;

  /// No description provided for @alertAboveTarget.
  ///
  /// In en, this message translates to:
  /// **'Alert when rate ≥ {rate}'**
  String alertAboveTarget(String rate);

  /// No description provided for @alertBelowTarget.
  ///
  /// In en, this message translates to:
  /// **'Alert when rate ≤ {rate}'**
  String alertBelowTarget(String rate);

  /// No description provided for @deleteAlert.
  ///
  /// In en, this message translates to:
  /// **'Delete alert'**
  String get deleteAlert;

  /// No description provided for @homeWidget.
  ///
  /// In en, this message translates to:
  /// **'Home screen widget'**
  String get homeWidget;

  /// No description provided for @homeWidgetHint.
  ///
  /// In en, this message translates to:
  /// **'Add Convertiq widget from your launcher to see live rates'**
  String get homeWidgetHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'fr', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
