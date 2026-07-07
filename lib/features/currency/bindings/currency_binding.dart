import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';
import 'package:convertiq/core/controllers/app_settings_controller.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
import 'package:convertiq/features/currency/controllers/currency_controller.dart';
import 'package:get/get.dart';

/// Registers currency feature dependencies.
class CurrencyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CurrencyController>(
      () => CurrencyController(
        Get.find<CurrencyRepository>(),
        Get.find<UserPreferencesRepository>(),
        Get.find<ConnectivityService>(),
        Get.find<AppSettingsController>(),
      ),
    );
  }
}
