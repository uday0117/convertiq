import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/features/splash/controllers/splash_controller.dart';
import 'package:convertiq/features/splash/views/splash_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('Convertiq splash screen renders app name', (tester) async {
    Get.put(SplashController());

    await tester.pumpWidget(
      const GetMaterialApp(
        home: SplashView(),
      ),
    );

    expect(find.text(AppConstants.appName), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 400));
  });
}
