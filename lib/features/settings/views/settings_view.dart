import 'package:convertiq/app/routes/app_routes.dart';
import 'package:convertiq/core/services/premium_service.dart';
import 'package:convertiq/core/constants/settings_constants.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:convertiq/features/currency/widgets/currency_picker_sheet.dart';
import 'package:convertiq/features/settings/controllers/settings_controller.dart';
import 'package:convertiq/features/settings/widgets/settings_list_tile.dart';
import 'package:convertiq/features/settings/widgets/settings_section_header.dart';
import 'package:convertiq/features/settings/widgets/theme_mode_selector.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Main settings screen for app preferences and legal links.
class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Settings',
      showBackButton: true,
      body: Obx(() {
        final settings = controller.settings.value;
        if (settings == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final defaultCurrency = settings.defaultBaseCurrency;
        final currency = controller.currencyFor(defaultCurrency);

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SettingsSectionHeader(title: 'Appearance'),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Theme',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 12),
                    ThemeModeSelector(
                      selectedMode: controller.selectedThemeMode,
                      onModeSelected: controller.setThemeMode,
                      enabled: !controller.isSaving.value,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SettingsSectionHeader(title: 'Conversion'),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SettingsListTile(
                      title: 'Default currency',
                      subtitle: currency?.name ?? defaultCurrency,
                      value: defaultCurrency,
                      icon: Icons.currency_exchange_rounded,
                      onTap: () => _pickDefaultCurrency(context),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Decimal precision',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 8),
                    _DecimalPrecisionSelector(
                      selected: settings.decimalPlaces,
                      onSelected: controller.setDecimalPlaces,
                      enabled: !controller.isSaving.value,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Refresh interval',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 8),
                    _RefreshIntervalSelector(
                      selectedMinutes: settings.refreshIntervalMinutes,
                      onSelected: controller.setRefreshIntervalMinutes,
                      enabled: !controller.isSaving.value,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SettingsSectionHeader(title: 'Premium'),
              AppCard(
                child: Obx(() {
                  final isPremium = controller.isPremiumActive;
                  final remaining = Get.isRegistered<PremiumService>()
                      ? Get.find<PremiumService>().remainingPremiumTime
                      : null;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        isPremium ? 'Ad-free mode active' : 'Go ad-free',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isPremium && remaining != null
                            ? 'Premium expires in ${_formatRemaining(remaining)}.'
                            : 'Watch a short ad to remove ads for 24 hours.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                      ),
                      if (!isPremium) ...[
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: controller.isLoadingRewarded.value
                              ? null
                              : controller.watchAdForPremium,
                          icon: controller.isLoadingRewarded.value
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.workspace_premium_rounded),
                          label: const Text('Watch ad for ad-free mode'),
                        ),
                      ],
                    ],
                  );
                }),
              ),
              const SizedBox(height: 20),
              const SettingsSectionHeader(title: 'Legal'),
              AppCard(
                child: Column(
                  children: [
                    SettingsListTile(
                      title: SettingsConstants.privacyPolicyTitle,
                      icon: Icons.privacy_tip_outlined,
                      onTap: () => Get.toNamed(AppRoutes.privacyPolicy),
                    ),
                    const SizedBox(height: 8),
                    SettingsListTile(
                      title: SettingsConstants.termsTitle,
                      icon: Icons.description_outlined,
                      onTap: () => Get.toNamed(AppRoutes.termsOfService),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SettingsSectionHeader(title: 'About'),
              AppCard(
                child: Column(
                  children: [
                    SettingsListTile(
                      title: SettingsConstants.aboutTitle,
                      icon: Icons.info_outline_rounded,
                      onTap: () => Get.toNamed(AppRoutes.about),
                    ),
                    const SizedBox(height: 8),
                    SettingsListTile(
                      title: 'App information',
                      icon: Icons.smartphone_rounded,
                      onTap: () => Get.toNamed(AppRoutes.appInformation),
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

  Future<void> _pickDefaultCurrency(BuildContext context) async {
    final settings = controller.settings.value;
    if (settings == null || controller.currencies.isEmpty) return;

    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => CurrencyPickerSheet(
        title: 'Default currency',
        currencies: controller.currencies,
        selectedCode: settings.defaultBaseCurrency,
      ),
    );

    if (selected != null) {
      await controller.setDefaultCurrency(selected);
    }
  }

  String _formatRemaining(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }
}

class _DecimalPrecisionSelector extends StatelessWidget {
  const _DecimalPrecisionSelector({
    required this.selected,
    required this.onSelected,
    required this.enabled,
  });

  final int selected;
  final ValueChanged<int> onSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<int>(
      segments: SettingsConstants.decimalPrecisionOptions
          .map(
            (places) => ButtonSegment<int>(
              value: places,
              label: Text('$places'),
            ),
          )
          .toList(),
      selected: {selected},
      onSelectionChanged:
          enabled ? (selection) => onSelected(selection.first) : null,
      showSelectedIcon: false,
    );
  }
}

class _RefreshIntervalSelector extends StatelessWidget {
  const _RefreshIntervalSelector({
    required this.selectedMinutes,
    required this.onSelected,
    required this.enabled,
  });

  final int selectedMinutes;
  final ValueChanged<int> onSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<int>(
      key: ValueKey(selectedMinutes),
      initialValue: selectedMinutes,
      decoration: const InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      items: SettingsConstants.refreshIntervalOptions
          .map(
            (option) => DropdownMenuItem<int>(
              value: option.minutes,
              child: Text(option.label),
            ),
          )
          .toList(),
      onChanged: enabled
          ? (value) {
              if (value != null) onSelected(value);
            }
          : null,
    );
  }
}
