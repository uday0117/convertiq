// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Convertiq';

  @override
  String get from => 'Von';

  @override
  String get to => 'Nach';

  @override
  String get amount => 'Betrag';

  @override
  String get calculator => 'Rechner';

  @override
  String get convertedAmount => 'Umgerechneter Betrag';

  @override
  String get copyResult => 'Ergebnis kopieren';

  @override
  String get shareResult => 'Ergebnis teilen';

  @override
  String get searchCurrency => 'Währung suchen';

  @override
  String get noCurrenciesFound => 'Keine Währungen gefunden';

  @override
  String get recentConversions => 'Letzte Umrechnungen';

  @override
  String get clear => 'Löschen';

  @override
  String get noRecentConversions => 'Keine letzten Umrechnungen';

  @override
  String get noRecentConversionsMessage =>
      'Ihr Umrechnungsverlauf erscheint hier.';

  @override
  String get viewRateHistory => 'Kursverlauf anzeigen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get offlineMessage =>
      'Sie sind offline. Zwischengespeicherte Kurse werden angezeigt, sofern verfügbar.';

  @override
  String get conversionFailed => 'Umrechnung fehlgeschlagen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get copied => 'Kopiert';

  @override
  String get unableToLoadCurrencies => 'Währungen konnten nicht geladen werden';

  @override
  String exchangeRate(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String updatedAt(String date) {
    return 'Aktualisiert $date';
  }

  @override
  String get selectCurrency => 'Währung wählen';

  @override
  String get language => 'Sprache';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get english => 'Englisch';

  @override
  String get spanish => 'Spanisch';

  @override
  String get french => 'Französisch';

  @override
  String get german => 'Deutsch';

  @override
  String get hindi => 'Hindi';

  @override
  String get arabic => 'Arabisch';

  @override
  String get portuguese => 'Portugiesisch';

  @override
  String get japanese => 'Japanisch';

  @override
  String shareViaApp(String appName) {
    return 'Über $appName';
  }

  @override
  String shareRateLine(String from, String rate, String to) {
    return 'Kurs: 1 $from = $rate $to';
  }

  @override
  String shareUpdatedLine(String date) {
    return 'Aktualisiert: $date';
  }

  @override
  String get favoriteCurrencies => 'Favoriten';

  @override
  String get multiCurrencyCompare => 'Schnellvergleich';

  @override
  String get multiCurrencyHint => 'Gleicher Betrag in Ihren Favoritenwährungen';

  @override
  String get popularCurrencies => 'Beliebte Währungen';

  @override
  String get splashTagline =>
      'Schnelle, zuverlässige Währungsumrechnung mit Live-Kursen';

  @override
  String get getStarted => 'Loslegen';

  @override
  String get splashFeatureLiveRates => 'Live-Wechselkurse in Echtzeit';

  @override
  String get splashFeatureHistory => 'Historische Charts und Kursstatistiken';

  @override
  String get splashFeatureOffline =>
      'Funktioniert offline mit zwischengespeicherten Kursen';

  @override
  String get tipSplit => 'Trinkgeld & teilen';

  @override
  String get tipSplitTitle => 'Trinkgeld & Rechnung teilen';

  @override
  String get billAmount => 'Rechnungsbetrag';

  @override
  String get tipPercent => 'Trinkgeld-Prozent';

  @override
  String get splitBetween => 'Aufteilen auf';

  @override
  String get people => 'Personen';

  @override
  String get tipAmount => 'Trinkgeld';

  @override
  String get totalWithTip => 'Gesamt mit Trinkgeld';

  @override
  String get perPerson => 'Pro Person';

  @override
  String get rateAdjustment => 'Kursanpassung';

  @override
  String get rateAdjustmentHint =>
      'Anpassen für Flughafen, Hotel oder Straßenwechsel';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get adjusted => 'angepasst';

  @override
  String get rateAlerts => 'Kursalarme';

  @override
  String get createRateAlert => 'Alarm erstellen';

  @override
  String currentRate(String rate) {
    return 'Aktueller Kurs: $rate';
  }

  @override
  String get targetRate => 'Zielkurs';

  @override
  String get targetRateHint =>
      'Benachrichtigen wenn 1 Ausgangswährung diesen Kurs erreicht';

  @override
  String get alertWhenAbove => 'Darüber';

  @override
  String get alertWhenBelow => 'Darunter';

  @override
  String get createAlert => 'Alarm erstellen';

  @override
  String get activeAlerts => 'Aktive Alarme';

  @override
  String get triggeredAlerts => 'Ausgelöste Alarme';

  @override
  String get noRateAlerts => 'Keine Alarme';

  @override
  String get noRateAlertsMessage =>
      'Zielkurs festlegen und bei Erreichen benachrichtigt werden.';

  @override
  String alertAboveTarget(String rate) {
    return 'Alarm wenn Kurs ≥ $rate';
  }

  @override
  String alertBelowTarget(String rate) {
    return 'Alarm wenn Kurs ≤ $rate';
  }

  @override
  String get deleteAlert => 'Alarm löschen';

  @override
  String get homeWidget => 'Startbildschirm-Widget';

  @override
  String get homeWidgetHint => 'Convertiq-Widget über den Launcher hinzufügen';
}
