import 'package:convertiq/core/base/base_controller.dart';
import 'package:convertiq/core/base/use_case.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/domain/entities/app_info.dart';
import 'package:convertiq/domain/usecases/get_app_info_use_case.dart';
import 'package:get/get.dart';

/// Controller for the app information screen.
class AppInformationController extends BaseController {
  AppInformationController(this._getAppInfoUseCase);

  final GetAppInfoUseCase _getAppInfoUseCase;

  final Rxn<AppInfo> appInfo = Rxn<AppInfo>();

  @override
  void onControllerReady() {
    super.onControllerReady();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    setLoading(true);
    try {
      appInfo.value = await _getAppInfoUseCase(const NoParams());
    } catch (_) {
      appInfo.value = const AppInfo(
        name: AppConstants.appName,
        version: AppConstants.appVersion,
      );
    } finally {
      setLoading(false);
    }
  }
}
