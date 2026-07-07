import 'package:convertiq/core/services/analytics_service.dart';
import 'package:convertiq/core/base/base_controller.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/utils/number_formatter.dart';
import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';
import 'package:convertiq/features/historical_rates/models/chart_data_point.dart';
import 'package:convertiq/features/historical_rates/models/chart_period.dart';
import 'package:convertiq/features/historical_rates/models/rate_statistics.dart';
import 'package:get/get.dart';

/// Controller for the historical exchange rate chart screen.
class HistoricalRatesController extends BaseController {
  HistoricalRatesController(
    this._repository,
    this._preferencesRepository,
  );

  final CurrencyRepository _repository;
  final UserPreferencesRepository _preferencesRepository;

  final RxString fromCurrency = 'USD'.obs;
  final RxString toCurrency = 'EUR'.obs;
  final Rx<ChartPeriod> selectedPeriod = ChartPeriod.thirtyDays.obs;
  final RxList<ChartDataPoint> chartDataPoints = <ChartDataPoint>[].obs;
  final Rxn<RateStatistics> statistics = Rxn<RateStatistics>();
  final RxBool hasLoadError = false.obs;
  final RxnString errorMessage = RxnString();

  int _decimalPlaces = 2;

  int get decimalPlaces => _decimalPlaces;

  String get pairLabel => '1 ${fromCurrency.value} → ${toCurrency.value}';

  @override
  void onControllerReady() {
    super.onControllerReady();
    _readArguments();
    loadHistoricalRates();
  }

  void _readArguments() {
    final arguments = Get.arguments;
    if (arguments is Map) {
      final from = arguments['from'];
      final to = arguments['to'];
      if (from is String && from.isNotEmpty) {
        fromCurrency.value = from.toUpperCase();
      }
      if (to is String && to.isNotEmpty) {
        toCurrency.value = to.toUpperCase();
      }
    }
  }

  Future<void> loadHistoricalRates() async {
    hasLoadError.value = false;
    errorMessage.value = null;
    setLoading(true);

    try {
      final settings = await _preferencesRepository.getAppSettings();
      _decimalPlaces = settings.decimalPlaces;

      final today = _today();
      final startDate = today.subtract(Duration(days: selectedPeriod.value.days));

      if (fromCurrency.value == toCurrency.value) {
        chartDataPoints.assignAll(
          _buildFlatSeries(startDate: startDate, endDate: today),
        );
      } else {
        final timeSeries = await _repository.getTimeSeriesRates(
          startDate: startDate,
          endDate: today,
          base: fromCurrency.value,
          symbols: [toCurrency.value],
        );

        chartDataPoints.assignAll(
          _buildSeriesFromRates(
            rates: timeSeries.rates,
            targetCurrency: toCurrency.value,
          ),
        );
      }

      if (chartDataPoints.isEmpty) {
        statistics.value = null;
        hasLoadError.value = true;
        errorMessage.value = 'No historical data available for this period.';
        return;
      }

      statistics.value = RateStatistics.fromDataPoints(chartDataPoints);
      _logAnalyticsView();
    } on AppException catch (error) {
      chartDataPoints.clear();
      statistics.value = null;
      hasLoadError.value = true;
      errorMessage.value = error.message;
    } catch (error) {
      chartDataPoints.clear();
      statistics.value = null;
      hasLoadError.value = true;
      errorMessage.value = error.toString();
    } finally {
      setLoading(false);
    }
  }

  void selectPeriod(ChartPeriod period) {
    if (selectedPeriod.value == period) return;
    selectedPeriod.value = period;
    loadHistoricalRates();
  }

  Future<void> retry() => loadHistoricalRates();

  String formatRate(double value) =>
      NumberFormatter.formatRate(value, decimalPlaces: decimalPlaces);

  String formatPercentage(double value) {
    final sign = value > 0 ? '+' : '';
    return '$sign${NumberFormatter.formatAmount(value, decimalPlaces: 2, useGrouping: false)}%';
  }

  List<ChartDataPoint> _buildSeriesFromRates({
    required Map<DateTime, Map<String, double>> rates,
    required String targetCurrency,
  }) {
    final entries = rates.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return entries
        .map((entry) {
          final rate = entry.value[targetCurrency];
          if (rate == null) return null;
          return ChartDataPoint(date: entry.key, rate: rate);
        })
        .whereType<ChartDataPoint>()
        .toList();
  }

  List<ChartDataPoint> _buildFlatSeries({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    final points = <ChartDataPoint>[];
    var current = startDate;

    while (!current.isAfter(endDate)) {
      points.add(ChartDataPoint(date: current, rate: 1));
      current = current.add(const Duration(days: 1));
    }

    return points;
  }

  DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  void _logAnalyticsView() {
    if (!Get.isRegistered<AnalyticsService>()) return;

    Get.find<AnalyticsService>().logHistoricalRatesViewed(
      from: fromCurrency.value,
      to: toCurrency.value,
      period: selectedPeriod.value.name,
    );
  }
}
