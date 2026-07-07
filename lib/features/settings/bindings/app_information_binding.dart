import 'package:convertiq/domain/usecases/get_app_info_use_case.dart';
import 'package:convertiq/features/settings/controllers/app_information_controller.dart';
import 'package:get/get.dart';

/// Registers app information screen dependencies.
class AppInformationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppInformationController>(
      () => AppInformationController(Get.find<GetAppInfoUseCase>()),
    );
  }
}
