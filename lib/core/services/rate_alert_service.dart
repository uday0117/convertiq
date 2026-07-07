import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:convertiq/domain/entities/rate_alert.dart';
import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';
import 'package:convertiq/core/services/notification_service.dart';
import 'package:get/get.dart';

/// Checks stored rate alerts and fires notifications when targets are hit.
class RateAlertService extends GetxService {
  RateAlertService(
    this._preferencesRepository,
    this._currencyRepository,
    this._notificationService,
  );

  static const _tag = 'RateAlertService';

  final UserPreferencesRepository _preferencesRepository;
  final CurrencyRepository _currencyRepository;
  final NotificationService _notificationService;

  final RxList<RateAlert> alerts = <RateAlert>[].obs;

  Future<RateAlertService> init() async {
    await loadAlerts();
    return this;
  }

  Future<void> loadAlerts() async {
    alerts.assignAll(await _preferencesRepository.getRateAlerts());
  }

  Future<void> addAlert({
    required String fromCurrency,
    required String toCurrency,
    required double targetRate,
    required bool notifyWhenAbove,
  }) async {
    final activeCount = alerts.where((alert) => alert.isActive).length;
    if (activeCount >= 10) {
      throw StateError('Maximum of 10 active alerts reached');
    }

    final alert = RateAlert(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      fromCurrency: fromCurrency.toUpperCase(),
      toCurrency: toCurrency.toUpperCase(),
      targetRate: targetRate,
      notifyWhenAbove: notifyWhenAbove,
      createdAt: DateTime.now(),
    );

    await _preferencesRepository.addRateAlert(alert);
    await loadAlerts();
  }

  Future<void> removeAlert(String alertId) async {
    await _preferencesRepository.removeRateAlert(alertId);
    await loadAlerts();
  }

  Future<void> checkAlerts() async {
    final activeAlerts = alerts.where((alert) => alert.isActive).toList();
    if (activeAlerts.isEmpty) return;

    final updated = <RateAlert>[];
    var changed = false;

    for (final alert in alerts) {
      if (!alert.isActive) {
        updated.add(alert);
        continue;
      }

      try {
        final result = await _currencyRepository.convertAmount(
          from: alert.fromCurrency,
          to: alert.toCurrency,
          amount: 1,
        );

        final currentRate = result.rate;
        final triggered = alert.notifyWhenAbove
            ? currentRate >= alert.targetRate
            : currentRate <= alert.targetRate;

        if (triggered) {
          changed = true;
          final direction = alert.notifyWhenAbove ? 'reached or exceeded' : 'dropped to or below';
          await _notificationService.showRateAlert(
            id: alert.id.hashCode,
            title: '${AppConstants.appName} rate alert',
            body:
                '${alert.fromCurrency}/${alert.toCurrency} $direction '
                '${alert.targetRate.toStringAsFixed(4)} (now ${currentRate.toStringAsFixed(4)})',
          );
          updated.add(alert.copyWith(triggeredAt: DateTime.now()));
        } else {
          updated.add(alert);
        }
      } catch (error, stackTrace) {
        AppLogger.error(
          'Failed to check alert ${alert.id}',
          tag: _tag,
          error: error,
          stackTrace: stackTrace,
        );
        updated.add(alert);
      }
    }

    if (changed) {
      await _preferencesRepository.saveRateAlerts(updated);
      await loadAlerts();
    }
  }
}
