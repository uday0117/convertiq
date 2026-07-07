import 'dart:async';

import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/base/base_controller.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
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
  final Rxn<ExchangeRates> latestRates = Rxn<ExchangeRates>();
  final Rxn<ExchangeRates> historicalRates = Rxn<ExchangeRates>();
  final Rxn<TimeSeriesRates> timeSeriesRates = Rxn<TimeSeriesRates>();
  final Rxn<ConversionResult> conversionResult = Rxn<ConversionResult>();
  final RxString fromCurrency = 'USD'.obs;
  final RxString toCurrency = 'EUR'.obs;
  final RxBool isOffline = false.obs;
  final RxBool isConverting = false.obs;
  final RxBool hasLoadError = false.obs;
  final RxnString errorMessage = RxnString();

  Timer? _debounceTimer;
  Timer? _refreshTimer;
  StreamSubscription<bool>? _connectivitySubscription;

  int get decimalPlaces => _appSettingsController.decimalPlaces;

  bool get showOfflineIndicator => _appSettingsController.showOfflineIndicator;

  Currency? currencyFor(String code) {
    return currencies.firstWhereOrNull(
      (currency) => currency.code == code.toUpperCase(),
    );
  }

  String get formattedConvertedAmount {
    final result = conversionResult.value;
    if (result == null) return '—';
    return formatAmount(result.convertedAmount);
  }

  String? get exchangeRateLabel {
    final result = conversionResult.value;
    if (result == null) return null;
    return '1 ${result.fromCurrency} = '
        '${formatRate(result.rate)} ${result.toCurrency}';
  }

  String? get lastUpdatedLabel {
    final result = conversionResult.value;
    if (result == null) return null;
    return 'Updated ${NumberFormatter.formatCompactDate(result.date)}';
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

    try {
      await loadUserPreferences();
      final settings = _appSettingsController.settings.value;
      if (settings != null) {
        fromCurrency.value = settings.defaultBaseCurrency;
        toCurrency.value = settings.defaultTargetCurrency;
      }

      await _loadCurrencies();
      await _performLiveConversion();
      _restartRefreshTimer();
    } on AppException catch (error) {
      hasLoadError.value = true;
      errorMessage.value = error.message;
    } catch (error) {
      hasLoadError.value = true;
      errorMessage.value = error.toString();
    } finally {
      setLoading(false);
    }
  }

  Future<void> _initConnectivity() async {
    isOffline.value = !(await _connectivityService.isConnected);
    _connectivitySubscription =
        _connectivityService.onConnectivityChanged.listen((connected) {
      final wasOffline = isOffline.value;
      isOffline.value = !connected;

      if (wasOffline && connected && canConvert) {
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
      return;
    }

    final amount = parsedAmount!;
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
    } on AppException catch (error) {
      conversionResult.value = null;
      errorMessage.value = error.message;
    } catch (error) {
      conversionResult.value = null;
      errorMessage.value = error.toString();
    } finally {
      isConverting.value = false;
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
      'Copied',
      text,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> shareConversionResult() async {
    final result = conversionResult.value;
    if (result == null) return;

    await SharePlus.instance.share(ShareParams(text: buildShareText(result)));
    _logAnalyticsShare();
  }

  String buildShareText(ConversionResult result) {
    final amount = formatAmount(result.amount);
    final converted = formatAmount(result.convertedAmount);
    final rate = formatRate(result.rate);
    final date = NumberFormatter.formatCompactDate(result.date);

    return '$amount ${result.fromCurrency} = '
        '$converted ${result.toCurrency}\n'
        'Rate: 1 ${result.fromCurrency} = $rate ${result.toCurrency}\n'
        'Updated: $date\n'
        'Via ${AppConstants.appName}';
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

  Future<void> toggleFavorite(String currencyCode) => _run(() async {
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
      });

  Future<void> updateSettings(AppSettings settings) =>
      _appSettingsController.updateSettings(settings);

  Future<void> clearRecentConversions() => _run(() async {
        await _preferencesRepository.clearRecentConversions();
        recentConversions.clear();
      });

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
