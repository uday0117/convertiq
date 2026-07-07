// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Convertiq';

  @override
  String get from => 'De';

  @override
  String get to => 'Vers';

  @override
  String get amount => 'Montant';

  @override
  String get calculator => 'Calculatrice';

  @override
  String get convertedAmount => 'Montant converti';

  @override
  String get copyResult => 'Copier le résultat';

  @override
  String get shareResult => 'Partager le résultat';

  @override
  String get searchCurrency => 'Rechercher une devise';

  @override
  String get noCurrenciesFound => 'Aucune devise trouvée';

  @override
  String get recentConversions => 'Conversions récentes';

  @override
  String get clear => 'Effacer';

  @override
  String get noRecentConversions => 'Aucune conversion récente';

  @override
  String get noRecentConversionsMessage =>
      'Votre historique de conversions apparaîtra ici.';

  @override
  String get viewRateHistory => 'Voir l\'historique des taux';

  @override
  String get settings => 'Paramètres';

  @override
  String get offlineMessage =>
      'Vous êtes hors ligne. Affichage des taux en cache si disponibles.';

  @override
  String get conversionFailed => 'Échec de la conversion';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get retry => 'Réessayer';

  @override
  String get copied => 'Copié';

  @override
  String get unableToLoadCurrencies => 'Impossible de charger les devises';

  @override
  String exchangeRate(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String updatedAt(String date) {
    return 'Mis à jour $date';
  }

  @override
  String get selectCurrency => 'Choisir une devise';

  @override
  String get language => 'Langue';

  @override
  String get systemDefault => 'Par défaut du système';

  @override
  String get english => 'Anglais';

  @override
  String get spanish => 'Espagnol';

  @override
  String get french => 'Français';

  @override
  String get german => 'Allemand';

  @override
  String get hindi => 'Hindi';

  @override
  String get arabic => 'Arabe';

  @override
  String get portuguese => 'Portugais';

  @override
  String get japanese => 'Japonais';

  @override
  String shareViaApp(String appName) {
    return 'Via $appName';
  }

  @override
  String shareRateLine(String from, String rate, String to) {
    return 'Taux : 1 $from = $rate $to';
  }

  @override
  String shareUpdatedLine(String date) {
    return 'Mis à jour : $date';
  }

  @override
  String get favoriteCurrencies => 'Favoris';

  @override
  String get multiCurrencyCompare => 'Comparaison rapide';

  @override
  String get multiCurrencyHint => 'Le même montant dans vos devises favorites';

  @override
  String get popularCurrencies => 'Devises populaires';

  @override
  String get splashTagline =>
      'Conversion de devises rapide et fiable avec taux en direct';

  @override
  String get getStarted => 'Commencer';

  @override
  String get splashFeatureLiveRates =>
      'Taux de change en direct mis à jour en temps réel';

  @override
  String get splashFeatureHistory =>
      'Graphiques historiques et statistiques de taux';

  @override
  String get splashFeatureOffline =>
      'Fonctionne hors ligne avec des taux en cache';

  @override
  String get tipSplit => 'Pourboire et partage';

  @override
  String get tipSplitTitle => 'Pourboire et partage d\'addition';

  @override
  String get billAmount => 'Montant de l\'addition';

  @override
  String get tipPercent => 'Pourcentage de pourboire';

  @override
  String get splitBetween => 'Partager entre';

  @override
  String get people => 'personnes';

  @override
  String get tipAmount => 'Pourboire';

  @override
  String get totalWithTip => 'Total avec pourboire';

  @override
  String get perPerson => 'Par personne';

  @override
  String get rateAdjustment => 'Ajustement du taux';

  @override
  String get rateAdjustmentHint =>
      'Ajustez pour aéroport, hôtel ou change de rue';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get adjusted => 'ajusté';

  @override
  String get rateAlerts => 'Alertes de taux';

  @override
  String get createRateAlert => 'Créer une alerte';

  @override
  String currentRate(String rate) {
    return 'Taux actuel : $rate';
  }

  @override
  String get targetRate => 'Taux cible';

  @override
  String get targetRateHint => 'Notifier quand 1 devise source égale ce taux';

  @override
  String get alertWhenAbove => 'Au-dessus';

  @override
  String get alertWhenBelow => 'En dessous';

  @override
  String get createAlert => 'Créer l\'alerte';

  @override
  String get activeAlerts => 'Alertes actives';

  @override
  String get triggeredAlerts => 'Alertes déclenchées';

  @override
  String get noRateAlerts => 'Aucune alerte';

  @override
  String get noRateAlertsMessage =>
      'Définissez un taux cible et recevez une notification.';

  @override
  String alertAboveTarget(String rate) {
    return 'Alerte quand taux ≥ $rate';
  }

  @override
  String alertBelowTarget(String rate) {
    return 'Alerte quand taux ≤ $rate';
  }

  @override
  String get deleteAlert => 'Supprimer l\'alerte';

  @override
  String get homeWidget => 'Widget d\'accueil';

  @override
  String get homeWidgetHint =>
      'Ajoutez le widget Convertiq depuis votre lanceur';
}
