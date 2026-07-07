// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Convertiq';

  @override
  String get from => 'De';

  @override
  String get to => 'A';

  @override
  String get amount => 'Cantidad';

  @override
  String get calculator => 'Calculadora';

  @override
  String get convertedAmount => 'Cantidad convertida';

  @override
  String get copyResult => 'Copiar resultado';

  @override
  String get shareResult => 'Compartir resultado';

  @override
  String get searchCurrency => 'Buscar moneda';

  @override
  String get noCurrenciesFound => 'No se encontraron monedas';

  @override
  String get recentConversions => 'Conversiones recientes';

  @override
  String get clear => 'Borrar';

  @override
  String get noRecentConversions => 'Sin conversiones recientes';

  @override
  String get noRecentConversionsMessage =>
      'Tu historial de conversiones aparecerá aquí.';

  @override
  String get viewRateHistory => 'Ver historial de tipos';

  @override
  String get settings => 'Ajustes';

  @override
  String get offlineMessage =>
      'Estás sin conexión. Mostrando tipos en caché cuando estén disponibles.';

  @override
  String get conversionFailed => 'Error en la conversión';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get retry => 'Reintentar';

  @override
  String get copied => 'Copiado';

  @override
  String get unableToLoadCurrencies => 'No se pudieron cargar las monedas';

  @override
  String exchangeRate(String from, String rate, String to) {
    return '1 $from = $rate $to';
  }

  @override
  String updatedAt(String date) {
    return 'Actualizado $date';
  }

  @override
  String get selectCurrency => 'Seleccionar moneda';

  @override
  String get language => 'Idioma';

  @override
  String get systemDefault => 'Predeterminado del sistema';

  @override
  String get english => 'Inglés';

  @override
  String get spanish => 'Español';

  @override
  String get french => 'Francés';

  @override
  String get german => 'Alemán';

  @override
  String get hindi => 'Hindi';

  @override
  String get arabic => 'Árabe';

  @override
  String get portuguese => 'Portugués';

  @override
  String get japanese => 'Japonés';

  @override
  String shareViaApp(String appName) {
    return 'Vía $appName';
  }

  @override
  String shareRateLine(String from, String rate, String to) {
    return 'Tipo: 1 $from = $rate $to';
  }

  @override
  String shareUpdatedLine(String date) {
    return 'Actualizado: $date';
  }

  @override
  String get favoriteCurrencies => 'Favoritos';

  @override
  String get multiCurrencyCompare => 'Comparación rápida';

  @override
  String get multiCurrencyHint => 'El mismo importe en tus monedas favoritas';

  @override
  String get popularCurrencies => 'Monedas populares';

  @override
  String get splashTagline =>
      'Conversión de divisas rápida y fiable con tipos en vivo';

  @override
  String get getStarted => 'Comenzar';

  @override
  String get splashFeatureLiveRates =>
      'Tipos de cambio en vivo actualizados al instante';

  @override
  String get splashFeatureHistory =>
      'Gráficos históricos y estadísticas de tipos';

  @override
  String get splashFeatureOffline => 'Funciona sin conexión con tipos en caché';

  @override
  String get tipSplit => 'Propina y dividir';

  @override
  String get tipSplitTitle => 'Propina y dividir cuenta';

  @override
  String get billAmount => 'Importe de la cuenta';

  @override
  String get tipPercent => 'Porcentaje de propina';

  @override
  String get splitBetween => 'Dividir entre';

  @override
  String get people => 'personas';

  @override
  String get tipAmount => 'Propina';

  @override
  String get totalWithTip => 'Total con propina';

  @override
  String get perPerson => 'Por persona';

  @override
  String get rateAdjustment => 'Ajuste de tipo';

  @override
  String get rateAdjustmentHint =>
      'Ajusta para aeropuerto, hotel o cambio callejero';

  @override
  String get reset => 'Restablecer';

  @override
  String get adjusted => 'ajustado';

  @override
  String get rateAlerts => 'Alertas de tipo';

  @override
  String get createRateAlert => 'Crear alerta';

  @override
  String currentRate(String rate) {
    return 'Tipo actual: $rate';
  }

  @override
  String get targetRate => 'Tipo objetivo';

  @override
  String get targetRateHint =>
      'Notificar cuando 1 moneda origen iguale este tipo';

  @override
  String get alertWhenAbove => 'Arriba';

  @override
  String get alertWhenBelow => 'Abajo';

  @override
  String get createAlert => 'Crear alerta';

  @override
  String get activeAlerts => 'Alertas activas';

  @override
  String get triggeredAlerts => 'Alertas activadas';

  @override
  String get noRateAlerts => 'Sin alertas';

  @override
  String get noRateAlertsMessage =>
      'Establece un tipo objetivo y recibe una notificación.';

  @override
  String alertAboveTarget(String rate) {
    return 'Alerta cuando tipo ≥ $rate';
  }

  @override
  String alertBelowTarget(String rate) {
    return 'Alerta cuando tipo ≤ $rate';
  }

  @override
  String get deleteAlert => 'Eliminar alerta';

  @override
  String get homeWidget => 'Widget de inicio';

  @override
  String get homeWidgetHint => 'Añade el widget Convertiq desde tu launcher';
}
