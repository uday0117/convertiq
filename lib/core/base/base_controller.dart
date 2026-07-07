import 'package:get/get.dart';

/// Base controller with common lifecycle hooks for GetX controllers.
abstract class BaseController extends GetxController {
  final RxBool isLoading = false.obs;

  void setLoading(bool value) => isLoading.value = value;

  @override
  void onInit() {
    super.onInit();
    onControllerInit();
  }

  @override
  void onReady() {
    super.onReady();
    onControllerReady();
  }

  @override
  void onClose() {
    onControllerClose();
    super.onClose();
  }

  /// Override to perform initialization logic when the controller is created.
  void onControllerInit() {}

  /// Override to perform logic after the widget is rendered.
  void onControllerReady() {}

  /// Override to clean up resources before the controller is disposed.
  void onControllerClose() {}
}
