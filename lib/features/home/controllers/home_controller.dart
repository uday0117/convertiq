import 'package:convertiq/core/base/base_controller.dart';
import 'package:convertiq/core/base/use_case.dart';
import 'package:convertiq/domain/entities/app_info.dart';
import 'package:convertiq/domain/usecases/get_app_info_use_case.dart';
import 'package:get/get.dart';

/// Controller for the home screen.
class HomeController extends BaseController {
  HomeController(this._getAppInfoUseCase);

  final GetAppInfoUseCase _getAppInfoUseCase;

  final Rxn<AppInfo> appInfo = Rxn<AppInfo>();

  @override
  void onControllerInit() {
    super.onControllerInit();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    setLoading(true);
    try {
      appInfo.value = await _getAppInfoUseCase(const NoParams());
    } finally {
      setLoading(false);
    }
  }
}
