import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';
import 'package:convertiq/features/historical_rates/controllers/historical_rates_controller.dart';
import 'package:get/get.dart';

/// Registers historical rates feature dependencies.
class HistoricalRatesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HistoricalRatesController>(
      () => HistoricalRatesController(
        Get.find<CurrencyRepository>(),
        Get.find<UserPreferencesRepository>(),
      ),
    );
  }
}
