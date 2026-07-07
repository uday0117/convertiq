import 'package:convertiq/core/base/base_controller.dart';
import 'package:convertiq/core/services/rate_alert_service.dart';
import 'package:convertiq/core/utils/number_formatter.dart';
import 'package:convertiq/domain/entities/rate_alert.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller for managing exchange rate alerts.
class RateAlertsController extends BaseController {
  RateAlertsController(this._rateAlertService);

  final RateAlertService _rateAlertService;

  final TextEditingController targetRateController = TextEditingController();
  final RxBool notifyWhenAbove = true.obs;
  final RxBool isAdding = false.obs;

  String get fromCurrency => Get.arguments?['from'] as String? ?? 'USD';
  String get toCurrency => Get.arguments?['to'] as String? ?? 'EUR';
  double? get currentRate => Get.arguments?['rate'] as double?;

  List<RateAlert> get alerts => _rateAlertService.alerts;

  List<RateAlert> get activeAlerts =>
      alerts.where((alert) => alert.isActive).toList();

  List<RateAlert> get triggeredAlerts =>
      alerts.where((alert) => !alert.isActive).toList();

  @override
  void onControllerReady() {
    super.onControllerReady();
    final rate = currentRate;
    if (rate != null) {
      targetRateController.text = NumberFormatter.formatRate(rate);
    }
  }

  @override
  void onClose() {
    targetRateController.dispose();
    super.onClose();
  }

  Future<void> addAlert() async {
    final text = targetRateController.text.trim();
    final target = double.tryParse(text);
    if (target == null || target <= 0) {
      Get.snackbar(
        'Invalid rate',
        'Enter a valid target exchange rate.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isAdding.value = true;
    try {
      await _rateAlertService.addAlert(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        targetRate: target,
        notifyWhenAbove: notifyWhenAbove.value,
      );
      targetRateController.clear();
      Get.snackbar(
        'Alert created',
        'We will notify you when the rate hits your target.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on StateError catch (error) {
      Get.snackbar(
        'Limit reached',
        error.message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (_) {
      Get.snackbar(
        'Failed',
        'Could not save the alert. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isAdding.value = false;
    }
  }

  Future<void> removeAlert(String alertId) async {
    await _rateAlertService.removeAlert(alertId);
  }
}
