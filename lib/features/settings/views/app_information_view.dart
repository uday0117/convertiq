import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/constants/frankfurter_constants.dart';
import 'package:convertiq/core/constants/settings_constants.dart';
import 'package:convertiq/core/controllers/app_settings_controller.dart';
import 'package:convertiq/core/utils/theme_mode_mapper.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/app_loader.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:convertiq/features/settings/controllers/app_information_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Detailed app information including version and current preferences.
class AppInformationView extends GetView<AppInformationController> {
  const AppInformationView({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.find<AppSettingsController>();

    return AppScaffold(
      title: 'App information',
      showBackButton: true,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const AppLoader(message: 'Loading app information...');
        }

        final info = controller.appInfo.value;
        final settings = settingsController.settings.value;
        final theme = Theme.of(context);

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Application',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Name', value: info?.name ?? AppConstants.appName),
                    _InfoRow(
                      label: 'Version',
                      value: info?.version ?? AppConstants.appVersion,
                    ),
                    _InfoRow(label: 'Platform', value: _platformLabel()),
                  ],
                ),
              ),
              if (settings != null) ...[
                const SizedBox(height: 12),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current preferences',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      _InfoRow(
                        label: 'Theme',
                        value: ThemeModeMapper.label(
                          ThemeModeMapper.fromStorageKey(settings.themeMode),
                        ),
                      ),
                      _InfoRow(
                        label: 'Default currency',
                        value: settings.defaultBaseCurrency,
                      ),
                      _InfoRow(
                        label: 'Decimal precision',
                        value: '${settings.decimalPlaces} places',
                      ),
                      _InfoRow(
                        label: 'Refresh interval',
                        value: _refreshLabel(settings.refreshIntervalMinutes),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Services',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    _InfoRow(
                      label: 'Exchange rates',
                      value: FrankfurterConstants.baseUrl,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  String _platformLabel() {
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'Android',
      TargetPlatform.iOS => 'iOS',
      TargetPlatform.macOS => 'macOS',
      TargetPlatform.windows => 'Windows',
      TargetPlatform.linux => 'Linux',
      TargetPlatform.fuchsia => 'Fuchsia',
    };
  }

  String _refreshLabel(int minutes) {
    for (final option in SettingsConstants.refreshIntervalOptions) {
      if (option.minutes == minutes) return option.label;
    }
    return '$minutes minutes';
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
