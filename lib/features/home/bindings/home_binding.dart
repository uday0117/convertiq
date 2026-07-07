import 'package:convertiq/features/home/controllers/home_controller.dart';
import 'package:convertiq/domain/usecases/get_app_info_use_case.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(Get.find<GetAppInfoUseCase>()),
    );
  }
}
