import 'package:convertiq/core/services/rate_alert_service.dart';
import 'package:convertiq/features/rate_alerts/controllers/rate_alerts_controller.dart';
import 'package:get/get.dart';

/// Registers rate alerts screen dependencies.
class RateAlertsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RateAlertsController>(
      () => RateAlertsController(Get.find<RateAlertService>()),
    );
  }
}
