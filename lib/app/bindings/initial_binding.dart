import 'package:convertiq/core/constants/frankfurter_constants.dart';
import 'package:convertiq/core/controllers/app_settings_controller.dart';
import 'package:convertiq/core/database/hive_service.dart';
import 'package:convertiq/core/di/core_binding.dart';
import 'package:convertiq/core/errors/error_handler.dart';
import 'package:convertiq/core/network/api_client.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
import 'package:convertiq/data/datasources/local/app_local_data_source.dart';
import 'package:convertiq/data/datasources/local/app_local_data_source_impl.dart';
import 'package:convertiq/data/datasources/local/currency_local_data_source.dart';
import 'package:convertiq/data/datasources/local/currency_local_data_source_impl.dart';
import 'package:convertiq/data/datasources/remote/app_remote_data_source.dart';
import 'package:convertiq/data/datasources/remote/app_remote_data_source_impl.dart';
import 'package:convertiq/data/datasources/remote/frankfurter_api_service.dart';
import 'package:convertiq/data/repositories/app_repository_impl.dart';
import 'package:convertiq/data/repositories/currency_repository_impl.dart';
import 'package:convertiq/data/repositories/user_preferences_repository_impl.dart';
import 'package:convertiq/domain/repositories/app_repository.dart';
import 'package:convertiq/domain/repositories/currency_repository.dart';
import 'package:convertiq/domain/repositories/user_preferences_repository.dart';
import 'package:convertiq/domain/usecases/get_app_info_use_case.dart';
import 'package:get/get.dart';

/// Registers app-wide dependencies that persist across routes.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    CoreBinding().dependencies();
    _registerFrankfurterClient();
    _registerDataSources();
    _registerRepositories();
    _registerControllers();
    _registerUseCases();
  }

  void _registerFrankfurterClient() {
    Get.lazyPut<ApiClient>(
      () => ApiClientImpl(
        connectivityService: Get.find<ConnectivityService>(),
        errorHandler: Get.find<ErrorHandler>(),
        baseUrl: FrankfurterConstants.baseUrl,
      ),
      tag: FrankfurterConstants.apiClientTag,
      fenix: true,
    );
  }

  void _registerDataSources() {
    Get.lazyPut<AppRemoteDataSource>(
      () => AppRemoteDataSourceImpl(apiClient: Get.find<ApiClient>()),
      fenix: true,
    );
    Get.lazyPut<AppLocalDataSource>(
      () => AppLocalDataSourceImpl(hiveService: Get.find<HiveService>()),
      fenix: true,
    );
    Get.lazyPut<CurrencyLocalDataSource>(
      () => CurrencyLocalDataSourceImpl(hiveService: Get.find<HiveService>()),
      fenix: true,
    );
    Get.lazyPut<FrankfurterApiService>(
      () => FrankfurterApiServiceImpl(
        apiClient: Get.find<ApiClient>(tag: FrankfurterConstants.apiClientTag),
      ),
      fenix: true,
    );
  }

  void _registerRepositories() {
    Get.lazyPut<AppRepository>(
      () => AppRepositoryImpl(
        remoteDataSource: Get.find<AppRemoteDataSource>(),
        localDataSource: Get.find<AppLocalDataSource>(),
        connectivityService: Get.find<ConnectivityService>(),
        errorHandler: Get.find<ErrorHandler>(),
      ),
      fenix: true,
    );
    Get.lazyPut<CurrencyRepository>(
      () => CurrencyRepositoryImpl(
        apiService: Get.find<FrankfurterApiService>(),
        localDataSource: Get.find<CurrencyLocalDataSource>(),
        connectivityService: Get.find<ConnectivityService>(),
      ),
      fenix: true,
    );
    Get.lazyPut<UserPreferencesRepository>(
      () => UserPreferencesRepositoryImpl(
        localDataSource: Get.find<AppLocalDataSource>(),
      ),
      fenix: true,
    );
  }

  void _registerControllers() {
    if (Get.isRegistered<AppSettingsController>()) return;

    Get.put<AppSettingsController>(
      AppSettingsController(Get.find<UserPreferencesRepository>()),
      permanent: true,
    );
  }

  void _registerUseCases() {
    Get.lazyPut<GetAppInfoUseCase>(
      () => GetAppInfoUseCase(Get.find<AppRepository>()),
      fenix: true,
    );
  }
}
