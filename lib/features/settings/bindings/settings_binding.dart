import 'package:convertiq/core/controllers/app_settings_controller.dart';
import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/features/settings/controllers/settings_controller.dart';
import 'package:get/get.dart';

/// Registers settings feature dependencies.
class SettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SettingsController>(
      () => SettingsController(
        Get.find<AppSettingsController>(),
        Get.find<CurrencyRepository>(),
      ),
    );
  }
}
