// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'Convertiq';

  @override
  String get from => 'से';

  @override
  String get to => 'को';

  @override
  String get amount => 'राशि';

  @override
  String get calculator => 'कैलकुलेटर';

  @override
  String get convertedAmount => 'रूपांतरित राशि';

  @override
  String get copyResult => 'परिणाम कॉपी करें';

  @override
  String get shareResult => 'परिणाम साझा करें';

  @override
  String get searchCurrency => 'मुद्रा खोजें';

  @override
  String get noCurrenciesFound => 'कोई मुद्रा नहीं मिली';

  @override
  String get recentConversions => 'हाल की रूपांतरण';

  @override
  String get clear => 'साफ़ करें';

  @override
  String get noRecentConversions => 'कोई हाल की रूपांतरण नहीं';

  @override
  String get noRecentConversionsMessage =>
      'आपका रूपांतरण इतिहास यहाँ दिखाई देगा।';

  @override
  String get viewRateHistory => 'दर इतिहास देखें';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get offlineMessage =>
      'आप ऑफ़लाइन हैं। उपलब्ध होने पर कैश की गई दरें दिखाई जा रही हैं।';

  @override
  String get conversionFailed => 'रूपांतरण विफल';

  @override
  String get tryAgain => 'पुनः प्रयास करें';

  @override
  String get retry => 'पुनः प्रयास';

  @override
  String get copied => 'कॉपी किया गया';

  @override
  String get unableToLoadCurrencies => 'मुद्राएँ लोड नहीं हो सकीं';

  @override
  String exchangeRate(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String updatedAt(String date) {
    return 'अपडेट $date';
  }

  @override
  String get selectCurrency => 'मुद्रा चुनें';

  @override
  String get language => 'भाषा';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get english => 'अंग्रेज़ी';

  @override
  String get spanish => 'स्पेनिश';

  @override
  String get french => 'फ़्रेंच';

  @override
  String get german => 'जर्मन';

  @override
  String get hindi => 'हिंदी';

  @override
  String get arabic => 'अरबी';

  @override
  String get portuguese => 'पुर्तगाली';

  @override
  String get japanese => 'जापानी';

  @override
  String shareViaApp(String appName) {
    return '$appName के माध्यम से';
  }

  @override
  String shareRateLine(String from, String rate, String to) {
    return 'दर: 1 $from = $rate $to';
  }

  @override
  String shareUpdatedLine(String date) {
    return 'अपडेट: $date';
  }

  @override
  String get favoriteCurrencies => 'पसंदीदा';

  @override
  String get multiCurrencyCompare => 'त्वरित तुलना';

  @override
  String get multiCurrencyHint => 'आपकी पसंदीदा मुद्राओं में वही राशि';

  @override
  String get popularCurrencies => 'लोकप्रिय मुद्राएँ';

  @override
  String get splashTagline =>
      'लाइव दरों और चार्ट के साथ तेज़, विश्वसनीय मुद्रा रूपांतरण';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get splashFeatureLiveRates =>
      'रीयल-टाइम में अपडेट होने वाली लाइव विनिमय दरें';

  @override
  String get splashFeatureHistory => 'ऐतिहासिक चार्ट और दर सांख्यिकी';

  @override
  String get splashFeatureOffline =>
      'कैश की गई दरों के साथ ऑफ़लाइन काम करता है';

  @override
  String get tipSplit => 'टिप और बँटवारा';

  @override
  String get tipSplitTitle => 'टिप और बिल बँटवारा';

  @override
  String get billAmount => 'बिल राशि';

  @override
  String get tipPercent => 'टिप प्रतिशत';

  @override
  String get splitBetween => 'बाँटें';

  @override
  String get people => 'लोग';

  @override
  String get tipAmount => 'टिप राशि';

  @override
  String get totalWithTip => 'टिप सहित कुल';

  @override
  String get perPerson => 'प्रति व्यक्ति';

  @override
  String get rateAdjustment => 'दर समायोजन';

  @override
  String get rateAdjustmentHint =>
      'एयरपोर्ट, होटल या सड़क विनिमय दर के लिए समायोजित करें';

  @override
  String get reset => 'रीसेट';

  @override
  String get adjusted => 'समायोजित';

  @override
  String get rateAlerts => 'दर अलर्ट';

  @override
  String get createRateAlert => 'अलर्ट बनाएँ';

  @override
  String currentRate(String rate) {
    return 'वर्तमान दर: $rate';
  }

  @override
  String get targetRate => 'लक्ष्य दर';

  @override
  String get targetRateHint =>
      'जब 1 स्रोत मुद्रा इस दर के बराबर हो तो सूचित करें';

  @override
  String get alertWhenAbove => 'ऊपर';

  @override
  String get alertWhenBelow => 'नीचे';

  @override
  String get createAlert => 'अलर्ट बनाएँ';

  @override
  String get activeAlerts => 'सक्रिय अलर्ट';

  @override
  String get triggeredAlerts => 'ट्रिगर हुए अलर्ट';

  @override
  String get noRateAlerts => 'कोई अलर्ट नहीं';

  @override
  String get noRateAlertsMessage =>
      'लक्ष्य दर सेट करें और पहुँचने पर सूचना पाएँ।';

  @override
  String alertAboveTarget(String rate) {
    return 'जब दर ≥ $rate तो अलर्ट';
  }

  @override
  String alertBelowTarget(String rate) {
    return 'जब दर ≤ $rate तो अलर्ट';
  }

  @override
  String get deleteAlert => 'अलर्ट हटाएँ';

  @override
  String get homeWidget => 'होम स्क्रीन विजेट';

  @override
  String get homeWidgetHint => 'लॉन्चर से Convertiq विजेट जोड़ें';
}
