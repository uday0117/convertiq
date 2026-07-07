import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/services/rate_alert_service.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/utils/number_formatter.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:convertiq/core/widgets/empty_state.dart';
import 'package:convertiq/domain/entities/rate_alert.dart';
import 'package:convertiq/features/rate_alerts/controllers/rate_alerts_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Screen to create and manage exchange rate alerts.
class RateAlertsView extends GetView<RateAlertsController> {
  const RateAlertsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return AppScaffold(
      title: l10n.rateAlerts,
      showBackButton: true,
      body: Obx(() {
        final alerts = Get.find<RateAlertService>().alerts;
        final active = alerts.where((alert) => alert.isActive).toList();
        final triggered = alerts.where((alert) => !alert.isActive).toList();

        return ListView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.createRateAlert,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${controller.fromCurrency} → ${controller.toCurrency}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (controller.currentRate != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.currentRate(
                        NumberFormatter.formatRate(controller.currentRate!),
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  TextField(
                    controller: controller.targetRateController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: l10n.targetRate,
                      helperText: l10n.targetRateHint,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () => SegmentedButton<bool>(
                      segments: [
                        ButtonSegment<bool>(
                          value: true,
                          label: Text(l10n.alertWhenAbove),
                          icon: const Icon(Icons.trending_up_rounded, size: 18),
                        ),
                        ButtonSegment<bool>(
                          value: false,
                          label: Text(l10n.alertWhenBelow),
                          icon: const Icon(Icons.trending_down_rounded, size: 18),
                        ),
                      ],
                      selected: {controller.notifyWhenAbove.value},
                      onSelectionChanged: (selection) =>
                          controller.notifyWhenAbove.value = selection.first,
                      showSelectedIcon: false,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Obx(
                    () => FilledButton.icon(
                      onPressed: controller.isAdding.value
                          ? null
                          : controller.addAlert,
                      icon: controller.isAdding.value
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.add_alert_rounded),
                      label: Text(l10n.createAlert),
                    ),
                  ),
                ],
              ),
            ),
            if (active.isNotEmpty) ...[
              const SizedBox(height: 20),
              Text(
                l10n.activeAlerts,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              ...active.map(
                (alert) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _AlertTile(
                    alert: alert,
                    onDelete: () => controller.removeAlert(alert.id),
                  ),
                ),
              ),
            ],
            if (triggered.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                l10n.triggeredAlerts,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              ...triggered.map(
                (alert) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _AlertTile(
                    alert: alert,
                    onDelete: () => controller.removeAlert(alert.id),
                  ),
                ),
              ),
            ],
            if (active.isEmpty && triggered.isEmpty) ...[
              const SizedBox(height: 24),
              EmptyState(
                title: l10n.noRateAlerts,
                message: l10n.noRateAlertsMessage,
                icon: Icons.notifications_none_rounded,
              ),
            ],
          ],
        );
      }),
    );
  }
}

class _AlertTile extends StatelessWidget {
  const _AlertTile({
    required this.alert,
    required this.onDelete,
  });

  final RateAlert alert;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(
            alert.notifyWhenAbove
                ? Icons.trending_up_rounded
                : Icons.trending_down_rounded,
            color: alert.isActive
                ? theme.colorScheme.primary
                : theme.colorScheme.outline,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alert.pairLabel,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  alert.notifyWhenAbove
                      ? l10n.alertAboveTarget(
                          NumberFormatter.formatRate(alert.targetRate),
                        )
                      : l10n.alertBelowTarget(
                          NumberFormatter.formatRate(alert.targetRate),
                        ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.deleteAlert,
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline_rounded),
          ),
        ],
      ),
    );
  }
}
