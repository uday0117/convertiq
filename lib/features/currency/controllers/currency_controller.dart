import 'dart:async';

import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/services/home_widget_service.dart';
import 'package:convertiq/core/services/rate_alert_service.dart';
import 'package:convertiq/core/base/base_controller.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/utils/number_formatter.dart';
import 'package:convertiq/core/utils/validators.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:convertiq/core/controllers/app_settings_controller.dart';
import 'package:convertiq/domain/entities/app_settings.dart';
import 'package:convertiq/domain/entities/conversion_result.dart';
import 'package:convertiq/domain/entities/currency.dart';
import 'package:convertiq/domain/entities/exchange_rates.dart';
import 'package:convertiq/domain/entities/recent_conversion.dart';
import 'package:convertiq/domain/entities/time_series_rates.dart';
import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';
import 'package:convertiq/features/currency/models/multi_currency_result.dart';
import 'package:convertiq/features/currency/widgets/tip_split_sheet.dart';
import 'package:convertiq/app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller for currency conversion and exchange rate operations.
class CurrencyController extends BaseController {
  CurrencyController(
    this._repository,
    this._preferencesRepository,
    this._connectivityService,
    this._appSettingsController,
  );

  final CurrencyRepository _repository;
  final UserPreferencesRepository _preferencesRepository;
  final ConnectivityService _connectivityService;
  final AppSettingsController _appSettingsController;

  final TextEditingController amountController =
      TextEditingController(text: '1');

  final RxList<Currency> currencies = <Currency>[].obs;
  final RxList<String> favoriteCurrencies = <String>[].obs;
  final RxList<RecentConversion> recentConversions = <RecentConversion>[].obs;
  final RxList<MultiCurrencyResult> multiCurrencyResults =
      <MultiCurrencyResult>[].obs;
  final Rxn<ExchangeRates> latestRates = Rxn<ExchangeRates>();
  final Rxn<ExchangeRates> historicalRates = Rxn<ExchangeRates>();
  final Rxn<TimeSeriesRates> timeSeriesRates = Rxn<TimeSeriesRates>();
  final Rxn<ConversionResult> conversionResult = Rxn<ConversionResult>();
  final RxnDouble dayChangePercent = RxnDouble();
  final RxString fromCurrency = 'USD'.obs;
  final RxString toCurrency = 'EUR'.obs;
  final RxBool isOffline = false.obs;
  final RxBool isConverting = false.obs;
  final RxBool hasLoadError = false.obs;
  final RxnString errorMessage = RxnString();

  Timer? _debounceTimer;
  Timer? _refreshTimer;
  StreamSubscription<bool>? _connectivitySubscription;
  Future<void>? _conversionInFlight;
  String? _lastConversionKey;
  var _isInitializing = false;

  int get decimalPlaces => _appSettingsController.decimalPlaces;

  double get rateAdjustmentPercent =>
      _appSettingsController.settings.value?.rateAdjustmentPercent ?? 0;

  bool get showOfflineIndicator => _appSettingsController.showOfflineIndicator;

  Currency? currencyFor(String code) {
    return currencies.firstWhereOrNull(
      (currency) => currency.code == code.toUpperCase(),
    );
  }

  String get formattedConvertedAmount {
    final result = conversionResult.value;
    if (result == null) return '—';
    return formatAmount(_adjustedConvertedAmount(result));
  }

  double _adjustedRate(ConversionResult result) {
    return result.rate * (1 + rateAdjustmentPercent / 100);
  }

  double _adjustedConvertedAmount(ConversionResult result) {
    final amount = parsedAmount ?? result.amount;
    return amount * _adjustedRate(result);
  }

  String? exchangeRateLabel(BuildContext context) {
    final result = conversionResult.value;
    if (result == null) return null;
    final rate = formatRate(_adjustedRate(result));
    final label = context.l10n.exchangeRate(
      result.fromCurrency,
      rate,
      result.toCurrency,
    );
    if (rateAdjustmentPercent == 0) return label;
    return '$label (${context.l10n.adjusted})';
  }

  String? lastUpdatedLabel(BuildContext context) {
    final result = conversionResult.value;
    if (result == null) return null;
    return context.l10n.updatedAt(
      NumberFormatter.formatCompactDate(result.date),
    );
  }

  String buildShareText(ConversionResult result, BuildContext context) {
    final l10n = context.l10n;
    final amount = formatAmount(result.amount);
    final converted = formatAmount(result.convertedAmount);
    final rate = formatRate(result.rate);
    final date = NumberFormatter.formatCompactDate(result.date);

    return '$amount ${result.fromCurrency} = '
        '$converted ${result.toCurrency}\n'
        '${l10n.shareRateLine(result.fromCurrency, rate, result.toCurrency)}\n'
        '${l10n.shareUpdatedLine(date)}\n'
        '${l10n.shareViaApp(AppConstants.appName)}';
  }

  bool get canCopyOrShare => conversionResult.value != null;

  double? get parsedAmount {
    final text = amountController.text.trim();
    if (!Validators.isNumeric(text)) return null;
    return double.parse(text);
  }

  bool get canConvert {
    final amount = parsedAmount;
    return amount != null && amount >= 0;
  }

  @override
  void onControllerInit() {
    super.onControllerInit();
    _initConnectivity();
    amountController.addListener(_onAmountChanged);
    ever(_appSettingsController.settings, (_) => _restartRefreshTimer());
  }

  @override
  void onControllerReady() {
    super.onControllerReady();
    initializeScreen();
  }

  @override
  void onClose() {
    _debounceTimer?.cancel();
    _refreshTimer?.cancel();
    _connectivitySubscription?.cancel();
    amountController.dispose();
    super.onClose();
  }

  Future<void> initializeScreen() async {
    hasLoadError.value = false;
    errorMessage.value = null;
    setLoading(true);
    _isInitializing = true;

    try {
      await loadUserPreferences();
      final settings = _appSettingsController.settings.value;
      if (settings != null) {
        fromCurrency.value = settings.defaultBaseCurrency;
        toCurrency.value = settings.defaultTargetCurrency;
      }

      await _loadCurrencies();
      await _performLiveConversion();
      unawaited(_refreshMultiCurrencyBoard());
      _restartRefreshTimer();
    } on AppException catch (error) {
      hasLoadError.value = true;
      errorMessage.value = error.message;
    } catch (error) {
      hasLoadError.value = true;
      errorMessage.value = error.toString();
    } finally {
      _isInitializing = false;
      setLoading(false);
    }
  }

  Future<void> _initConnectivity() async {
    isOffline.value = !(await _connectivityService.isConnected);
    _connectivitySubscription =
        _connectivityService.onConnectivityChanged.listen((connected) {
      final wasOffline = isOffline.value;
      isOffline.value = !connected;

      if (wasOffline && connected && canConvert && !_isInitializing) {
        _performLiveConversion();
      }
    });
  }

  void _onAmountChanged() {
    errorMessage.value = null;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(
      AppConstants.debounceDuration,
      _performLiveConversion,
    );
  }

  void swapCurrencies() {
    final previousFrom = fromCurrency.value;
    fromCurrency.value = toCurrency.value;
    toCurrency.value = previousFrom;
    _logAnalyticsSwap();
    _performLiveConversion();
  }

  void updateFromCurrency(String code) {
    fromCurrency.value = code.toUpperCase();
    _performLiveConversion();
  }

  void updateToCurrency(String code) {
    toCurrency.value = code.toUpperCase();
    _performLiveConversion();
  }

  void clearError() => errorMessage.value = null;

  Future<void> retry() => initializeScreen();

  Future<void> loadUserPreferences() => _run(() async {
        final results = await Future.wait([
          _preferencesRepository.getFavoriteCurrencies(),
          _preferencesRepository.getRecentConversions(),
        ]);

        favoriteCurrencies.assignAll(results[0] as List<String>);
        recentConversions.assignAll(results[1] as List<RecentConversion>);
      });

  void applySettings(AppSettings settings) {
    fromCurrency.value = settings.defaultBaseCurrency;
    toCurrency.value = settings.defaultTargetCurrency;
    if (canConvert) {
      _performLiveConversion();
    }
    _restartRefreshTimer();
  }

  void _restartRefreshTimer() {
    _refreshTimer?.cancel();
    _refreshTimer = null;

    final interval = _appSettingsController.refreshInterval;
    if (interval == null) return;

    _refreshTimer = Timer.periodic(interval, (_) {
      if (canConvert && !isConverting.value) {
        _performLiveConversion();
      }
    });
  }

  Future<void> loadCurrencies() => _run(() => _loadCurrencies());

  Future<void> _loadCurrencies() async {
    currencies.assignAll(await _repository.getCurrencies());
  }

  Future<void> loadLatestRates({
    String? base,
    List<String>? symbols,
  }) =>
      _run(() async {
        latestRates.value = await _repository.getLatestRates(
          base: base,
          symbols: symbols,
        );
      });

  Future<void> loadHistoricalRates({
    required DateTime date,
    String? base,
    List<String>? symbols,
  }) =>
      _run(() async {
        historicalRates.value = await _repository.getHistoricalRates(
          date: date,
          base: base,
          symbols: symbols,
        );
      });

  Future<void> loadTimeSeriesRates({
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  }) =>
      _run(() async {
        timeSeriesRates.value = await _repository.getTimeSeriesRates(
          startDate: startDate,
          endDate: endDate,
          base: base,
          symbols: symbols,
        );
      });

  Future<void> convert({
    required String from,
    required String to,
    required double amount,
    DateTime? date,
  }) =>
      _run(() async {
        final result = await _repository.convertAmount(
          from: from,
          to: to,
          amount: amount,
          date: date,
        );
        conversionResult.value = result;
        await _preferencesRepository.addRecentConversion(result);
        recentConversions.assignAll(
          await _preferencesRepository.getRecentConversions(),
        );
      });

  Future<void> _performLiveConversion() async {
    if (!canConvert) {
      conversionResult.value = null;
      dayChangePercent.value = null;
      multiCurrencyResults.clear();
      return;
    }

    final amount = parsedAmount!;
    final key =
        '${fromCurrency.value}|${toCurrency.value}|$amount';

    if (_conversionInFlight != null && _lastConversionKey == key) {
      return _conversionInFlight!;
    }

    _lastConversionKey = key;
    _conversionInFlight = _executeConversion(amount);
    try {
      await _conversionInFlight;
    } finally {
      _conversionInFlight = null;
    }
  }

  Future<void> _executeConversion(double amount) async {
    isConverting.value = true;
    errorMessage.value = null;

    try {
      final result = await _repository.convertAmount(
        from: fromCurrency.value,
        to: toCurrency.value,
        amount: amount,
      );
      conversionResult.value = result;
      await _saveRecentConversion(result);
      _logAnalyticsConversion(result);
      unawaited(_loadDayChange(result));
      unawaited(_refreshMultiCurrencyBoard());
      unawaited(_updateHomeWidget(result));
      unawaited(_checkRateAlerts());
    } on AppException catch (error) {
      conversionResult.value = null;
      dayChangePercent.value = null;
      errorMessage.value = error.message;
    } catch (error) {
      conversionResult.value = null;
      dayChangePercent.value = null;
      errorMessage.value = error.toString();
    } finally {
      isConverting.value = false;
    }
  }

  Future<void> _loadDayChange(ConversionResult result) async {
    if (result.fromCurrency == result.toCurrency) {
      dayChangePercent.value = null;
      return;
    }

    try {
      final yesterday = result.date.subtract(const Duration(days: 1));
      final historical = await _repository.getHistoricalRates(
        date: yesterday,
        base: result.fromCurrency,
        symbols: [result.toCurrency],
      );
      final previousRate = historical.rates[result.toCurrency];
      if (previousRate == null || previousRate == 0) {
        dayChangePercent.value = null;
        return;
      }

      dayChangePercent.value =
          ((result.rate - previousRate) / previousRate) * 100;
    } catch (_) {
      dayChangePercent.value = null;
    }
  }

  Future<void> _saveRecentConversion(ConversionResult result) async {
    try {
      await _preferencesRepository.addRecentConversion(result);
      recentConversions.assignAll(
        await _preferencesRepository.getRecentConversions(),
      );
    } catch (_) {
      // Recent history is non-critical; ignore persistence failures.
    }
  }

  void applyRecentConversion(RecentConversion conversion) {
    fromCurrency.value = conversion.fromCurrency;
    toCurrency.value = conversion.toCurrency;
    amountController.text = _plainAmount(conversion.amount);
    _logAnalyticsRecentApplied();
    _performLiveConversion();
  }

  void setAmountFromCalculator(double value) {
    amountController.text = _plainAmount(value);
    _performLiveConversion();
  }

  Future<void> copyConversionResult() async {
    final result = conversionResult.value;
    if (result == null) return;

    final text =
        '${formatAmount(result.convertedAmount)} ${result.toCurrency}';
    await Clipboard.setData(ClipboardData(text: text));
    _logAnalyticsCopy();
    Get.snackbar(
      Get.context!.l10n.copied,
      text,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> shareConversionResult() async {
    final result = conversionResult.value;
    if (result == null) return;

    await SharePlus.instance.share(
      ShareParams(text: buildShareText(result, Get.context!)),
    );
    _logAnalyticsShare();
  }

  String formatAmount(double value) {
    return NumberFormatter.formatAmount(
      value,
      decimalPlaces: decimalPlaces,
    );
  }

  String formatRate(double value) {
    return NumberFormatter.formatRate(
      value,
      decimalPlaces: decimalPlaces,
    );
  }

  String _plainAmount(double value) {
    if (value == value.roundToDouble()) {
      return value.round().toString();
    }
    return value.toString();
  }

  void selectPopularCurrency(String code, {required bool asTarget}) {
    final normalized = code.toUpperCase();
    if (asTarget) {
      if (normalized == fromCurrency.value) return;
      toCurrency.value = normalized;
    } else {
      if (normalized == toCurrency.value) return;
      fromCurrency.value = normalized;
    }
    _performLiveConversion();
  }

  Future<void> toggleFavorite(String currencyCode) async {
    try {
      final code = currencyCode.toUpperCase();
      final isFavorite = favoriteCurrencies.contains(code);

      if (isFavorite) {
        await _preferencesRepository.removeFavorite(code);
      } else {
        await _preferencesRepository.addFavorite(code);
      }

      favoriteCurrencies.assignAll(
        await _preferencesRepository.getFavoriteCurrencies(),
      );
      unawaited(_refreshMultiCurrencyBoard());
    } catch (_) {
      // Favorites are non-critical; ignore persistence failures.
    }
  }

  Future<void> updateSettings(AppSettings settings) =>
      _appSettingsController.updateSettings(settings);

  Future<void> setRateAdjustment(double percent) async {
    final current = _appSettingsController.settings.value;
    if (current == null) return;
    await _appSettingsController.updateSettings(
      current.copyWith(rateAdjustmentPercent: percent),
    );
    if (conversionResult.value != null) {
      conversionResult.refresh();
    }
  }

  double? get effectiveExchangeRate {
    final result = conversionResult.value;
    if (result == null) return null;
    return _adjustedRate(result);
  }

  Future<void> openTipSplit(BuildContext context) async {
    final result = conversionResult.value;
    final amount = parsedAmount;
    if (result == null || amount == null) {
      Get.snackbar(
        Get.context!.l10n.tipSplit,
        Get.context!.l10n.conversionFailed,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    await TipSplitSheet.show(
      context,
      billAmount: amount,
      fromCurrency: fromCurrency.value,
      toCurrency: toCurrency.value,
      exchangeRate: _adjustedRate(result),
      decimalPlaces: decimalPlaces,
    );
  }

  void openRateAlerts() {
    Get.toNamed(
      AppRoutes.rateAlerts,
      arguments: {
        'from': fromCurrency.value,
        'to': toCurrency.value,
        'rate': conversionResult.value?.rate,
      },
    );
  }

  Future<void> _updateHomeWidget(ConversionResult result) async {
    await HomeWidgetService.update(
      fromCurrency: result.fromCurrency,
      toCurrency: result.toCurrency,
      amount: formatAmount(result.amount),
      convertedAmount: formatAmount(_adjustedConvertedAmount(result)),
      rate: formatRate(_adjustedRate(result)),
      updatedAt: NumberFormatter.formatCompactDate(result.date),
    );
  }

  Future<void> _checkRateAlerts() async {
    if (!Get.isRegistered<RateAlertService>()) return;
    await Get.find<RateAlertService>().checkAlerts();
  }

  Future<void> clearRecentConversions() => _run(() async {
        await _preferencesRepository.clearRecentConversions();
        recentConversions.clear();
      });

  String get multiCurrencyAmountLabel {
    final amount = parsedAmount;
    if (amount == null) return '';
    return '${formatAmount(amount)} ${fromCurrency.value}';
  }

  Future<void> _refreshMultiCurrencyBoard() async {
    if (!canConvert) {
      multiCurrencyResults.clear();
      return;
    }

    final targets = favoriteCurrencies
        .where((code) => code != fromCurrency.value)
        .toList();

    if (targets.isEmpty) {
      multiCurrencyResults.clear();
      return;
    }

    try {
      final rates = await _repository.getLatestRates(
        base: fromCurrency.value,
        symbols: targets,
      );
      final amount = parsedAmount!;

      multiCurrencyResults.assignAll(
        targets
            .map((code) {
              final rate = rates.rates[code];
              if (rate == null || rate <= 0) return null;
              return MultiCurrencyResult(
                code: code,
                rate: rate,
                convertedAmount:
                    amount * rate * (1 + rateAdjustmentPercent / 100),
              );
            })
            .whereType<MultiCurrencyResult>()
            .toList(),
      );
    } catch (_) {
      multiCurrencyResults.clear();
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    errorMessage.value = null;
    setLoading(true);

    try {
      await action();
    } on AppException catch (error) {
      errorMessage.value = error.message;
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      setLoading(false);
    }
  }

  AnalyticsService? get _analytics =>
      Get.isRegistered<AnalyticsService>() ? Get.find<AnalyticsService>() : null;

  void _logAnalyticsConversion(ConversionResult result) {
    _analytics?.logCurrencyConverted(
      from: result.fromCurrency,
      to: result.toCurrency,
      amount: result.amount,
    );
  }

  void _logAnalyticsSwap() {
    _analytics?.logCurrenciesSwapped(
      from: fromCurrency.value,
      to: toCurrency.value,
    );
  }

  void _logAnalyticsCopy() {
    _analytics?.logConversionCopied(
      from: fromCurrency.value,
      to: toCurrency.value,
    );
  }

  void _logAnalyticsShare() {
    _analytics?.logConversionShared(
      from: fromCurrency.value,
      to: toCurrency.value,
    );
  }

  void _logAnalyticsRecentApplied() {
    _analytics?.logRecentConversionApplied();
  }
}
