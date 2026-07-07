import 'package:convertiq/app/app.dart';
import 'package:convertiq/app/bindings/initial_binding.dart';
import 'package:convertiq/core/controllers/app_settings_controller.dart';
import 'package:convertiq/core/di/core_binding.dart';
import 'package:convertiq/core/services/app_bootstrap.dart';
import 'package:convertiq/core/services/home_widget_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await CoreInitializer.init();
  InitialBinding().dependencies();
  await AppBootstrap.initializeServices();
  await HomeWidgetService.initialize();
  await Get.find<AppSettingsController>().initialize();

  runApp(const ConvertiqApp());
}
