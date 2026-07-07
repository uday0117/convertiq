import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/constants/locale_options.dart';
import 'package:convertiq/core/constants/settings_constants.dart';
import 'package:convertiq/core/services/premium_service.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/utils/theme_mode_mapper.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:convertiq/features/currency/widgets/currency_picker_sheet.dart';
import 'package:convertiq/features/settings/controllers/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

/// Main settings screen for app preferences and legal links.
class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return AppScaffold(
      title: l10n.settings,
      showBackButton: true,
      body: Obx(() {
        final settings = controller.settings.value;
        if (settings == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final defaultCurrency = settings.defaultBaseCurrency;
        final currency = controller.currencyFor(defaultCurrency);
        final localeLabel = AppLocaleOptions.labelForKey(
          controller.selectedLocaleKey,
          l10n,
        );
        final isSaving = controller.isSaving.value;

        return ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.defaultPadding,
            vertical: 12,
          ),
          children: [
            _PremiumTile(controller: controller),
            const SizedBox(height: 20),
            _SectionLabel(title: 'Appearance'),
            _SettingsTile(
              icon: Icons.language_rounded,
              title: l10n.language,
              subtitle: localeLabel,
              onTap: isSaving ? null : () => _pickLanguage(context),
            ),
            _SettingsTile(
              icon: Icons.palette_outlined,
              title: 'Theme',
              bottom: _ThemePicker(
                selected: controller.selectedThemeMode,
                enabled: !isSaving,
                onSelected: controller.setThemeMode,
              ),
            ),
            const SizedBox(height: 20),
            _SectionLabel(title: 'Converter'),
            _SettingsTile(
              icon: Icons.currency_exchange_rounded,
              title: 'Default currency',
              subtitle: currency?.name ?? defaultCurrency,
              trailing: Text(
                defaultCurrency,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () => _pickDefaultCurrency(context),
            ),
            _SettingsTile(
              icon: Icons.numbers_rounded,
              title: 'Decimal places',
              bottom: _DecimalPrecisionSelector(
                selected: settings.decimalPlaces,
                onSelected: controller.setDecimalPlaces,
                enabled: !isSaving,
              ),
            ),
            const SizedBox(height: 20),
            _SectionLabel(title: 'Legal'),
            _SettingsTile(
              icon: Icons.privacy_tip_outlined,
              title: SettingsConstants.privacyPolicyTitle,
              trailing: const Icon(Icons.open_in_new_rounded, size: 18),
              onTap: () => _launchUrl(AppConstants.privacyPolicyUrl),
            ),
            _SettingsTile(
              icon: Icons.description_outlined,
              title: SettingsConstants.termsTitle,
              trailing: const Icon(Icons.open_in_new_rounded, size: 18),
              onTap: () => _launchUrl(AppConstants.termsOfServiceUrl),
            ),
            const SizedBox(height: 28),
            Center(
              child: Text(
                '${AppConstants.appName} v${AppConstants.appVersion}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Center(
              child: Text(
                'UK Solutions',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      }),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _pickLanguage(BuildContext context) async {
    final l10n = context.l10n;
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                l10n.language,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ...AppLocaleOptions.options.map(
              (option) => ListTile(
                title: Text(AppLocaleOptions.labelForKey(option.key, l10n)),
                trailing: controller.selectedLocaleKey == option.key
                    ? Icon(
                        Icons.check_rounded,
                        color: Theme.of(context).colorScheme.primary,
                      )
                    : null,
                onTap: () => Navigator.pop(context, option.key),
              ),
            ),
          ],
        ),
      ),
    );

    if (selected != null) {
      await controller.setLocale(selected);
    }
  }

  Future<void> _pickDefaultCurrency(BuildContext context) async {
    final settings = controller.settings.value;
    if (settings == null || controller.currencies.isEmpty) return;

    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => CurrencyPickerSheet(
        title: context.l10n.selectCurrency,
        currencies: controller.currencies,
        selectedCode: settings.defaultBaseCurrency,
      ),
    );

    if (selected != null) {
      await controller.setDefaultCurrency(selected);
    }
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.bottom,
    this.onTap,
    this.showChevron = true,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget? bottom;
  final VoidCallback? onTap;
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(icon, color: theme.colorScheme.primary),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: theme.textTheme.bodyLarge),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (bottom == null && trailing != null) trailing!,
                  if (bottom == null &&
                      trailing == null &&
                      showChevron &&
                      onTap != null)
                    Icon(
                      Icons.chevron_right_rounded,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                ],
              ),
              if (bottom != null) ...[
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [bottom!],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _PremiumTile extends StatelessWidget {
  const _PremiumTile({required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(() {
      final isPremium = controller.isPremiumActive;
      final remaining = Get.isRegistered<PremiumService>()
          ? Get.find<PremiumService>().remainingPremiumTime
          : null;

      return Card(
        elevation: 0,
        color: theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                Icons.workspace_premium_rounded,
                color: theme.colorScheme.onPrimaryContainer,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isPremium ? 'Ad-free active' : 'Go ad-free',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      isPremium && remaining != null
                          ? 'Expires in ${_formatRemaining(remaining)}'
                          : 'Watch one ad for 24 hours without ads',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isPremium)
                FilledButton.tonal(
                  onPressed: controller.isLoadingRewarded.value
                      ? null
                      : controller.watchAdForPremium,
                  child: controller.isLoadingRewarded.value
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Watch ad'),
                ),
            ],
          ),
        ),
      );
    });
  }

  String _formatRemaining(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    if (hours > 0) return '${hours}h ${minutes}m';
    return '${minutes}m';
  }
}

class _ThemePicker extends StatelessWidget {
  const _ThemePicker({
    required this.selected,
    required this.onSelected,
    required this.enabled,
  });

  final ThemeMode selected;
  final ValueChanged<ThemeMode> onSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    const modes = [
      (ThemeMode.system, Icons.brightness_auto_rounded),
      (ThemeMode.light, Icons.light_mode_rounded),
      (ThemeMode.dark, Icons.dark_mode_rounded),
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: modes.map((entry) {
        final isSelected = selected == entry.$1;
        return Padding(
          padding: const EdgeInsets.only(left: 4),
          child: IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: ThemeModeMapper.label(entry.$1),
            onPressed: enabled ? () => onSelected(entry.$1) : null,
            icon: Icon(entry.$2),
            style: IconButton.styleFrom(
              backgroundColor: isSelected
                  ? Theme.of(context).colorScheme.primaryContainer
                  : null,
              foregroundColor: isSelected
                  ? Theme.of(context).colorScheme.onPrimaryContainer
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        );
      }).toList(),
    );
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
      style: SegmentedButton.styleFrom(
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}
