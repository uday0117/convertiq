import 'package:convertiq/core/constants/hive_constants.dart';
import 'package:convertiq/core/database/hive_service.dart';
import 'package:convertiq/core/errors/error_handler.dart';
import 'package:convertiq/core/network/api_client.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:get/get.dart';

/// Registers core infrastructure dependencies used across the app.
class CoreBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<ErrorHandler>(const ErrorHandler(), permanent: true);

    Get.lazyPut<ConnectivityService>(
      () => ConnectivityServiceImpl(),
      fenix: true,
    );

    Get.lazyPut<ApiClient>(
      () => ApiClientImpl(
        connectivityService: Get.find<ConnectivityService>(),
        errorHandler: Get.find<ErrorHandler>(),
      ),
      fenix: true,
    );
  }
}

/// Bootstraps async core services before the app starts.
abstract final class CoreInitializer {
  static const _tag = 'CoreInitializer';

  static Future<void> init() async {
    AppLogger.info('Initializing core services', tag: _tag);

    final hiveService = HiveServiceImpl();
    await hiveService.init();
    await hiveService.openBox(HiveConstants.cacheBox);
    await hiveService.openBox(HiveConstants.appBox);

    Get.put<HiveService>(hiveService, permanent: true);

    AppLogger.info('Core services initialized', tag: _tag);
  }
}
