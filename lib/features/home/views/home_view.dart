import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/app_loader.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:convertiq/features/home/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: AppConstants.appName,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const AppLoader(message: 'Loading...');
        }

        final info = controller.appInfo.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to ${AppConstants.appName}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your production-ready Flutter app is set up with GetX, '
                    'Material 3, and Clean Architecture.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (info != null) ...[
              const SizedBox(height: 16),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'App Info',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text('Name: ${info.name}'),
                    Text('Version: ${info.version}'),
                  ],
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}
