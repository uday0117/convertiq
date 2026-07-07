import 'package:convertiq/app/routes/app_routes.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/services/ad_service.dart';
import 'package:convertiq/core/utils/l10n_extension.dart';
import 'package:convertiq/core/widgets/app_button.dart';
import 'package:convertiq/core/widgets/ads/banner_ad_widget.dart';
import 'package:convertiq/core/widgets/ads/native_ad_home_widget.dart';
import 'package:convertiq/core/widgets/animated_fade_slide.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:convertiq/core/widgets/empty_state.dart';
import 'package:convertiq/core/widgets/skeletons/currency_view_skeleton.dart';
import 'package:convertiq/features/currency/controllers/currency_controller.dart';
import 'package:convertiq/features/currency/widgets/calculator_sheet.dart';
import 'package:convertiq/features/currency/widgets/conversion_error_banner.dart';
import 'package:convertiq/features/currency/widgets/converter_panel.dart';
import 'package:convertiq/features/currency/widgets/favorite_currencies_section.dart';
import 'package:convertiq/features/currency/widgets/multi_currency_board.dart';
import 'package:convertiq/features/currency/widgets/offline_banner.dart';
import 'package:convertiq/features/currency/widgets/popular_currencies_section.dart';
import 'package:convertiq/features/currency/widgets/quick_tools_row.dart';
import 'package:convertiq/features/currency/widgets/rate_adjustment_card.dart';
import 'package:convertiq/features/currency/widgets/recent_conversions_section.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Main currency converter screen.
class CurrencyView extends GetView<CurrencyController> {
  const CurrencyView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppScaffold(
      title: l10n.appName,
      useBrandHeader: true,
      padding: false,
      actions: [
        IconButton(
          tooltip: l10n.settings,
          onPressed: () => Get.toNamed(AppRoutes.settings),
          icon: const Icon(Icons.settings_rounded),
        ),
      ],
      body: Obx(() {
        if (controller.isLoading.value && controller.currencies.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(AppConstants.defaultPadding),
            child: CurrencyViewSkeleton(),
          );
        }

        if (controller.hasLoadError.value && controller.currencies.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: EmptyState(
              title: l10n.unableToLoadCurrencies,
              message: controller.errorMessage.value,
              icon: Icons.currency_exchange_rounded,
              actionLabel: l10n.retry,
              onAction: controller.retry,
            ),
          );
        }

        return _ConverterBody(controller: controller);
      }),
      bottomNavigationBar: const SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: BannerAdWidget(),
        ),
      ),
    );
  }
}

class _ConverterBody extends StatelessWidget {
  const _ConverterBody({required this.controller});

  final CurrencyController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Obx(() {
      final isBusy = controller.isLoading.value || controller.isConverting.value;
      final showOffline =
          controller.isOffline.value && controller.showOfflineIndicator;
      final errorMessage = controller.errorMessage.value;

      return SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showOffline) ...[
              const AnimatedFadeSlide(child: OfflineBanner()),
              const SizedBox(height: 16),
            ],
            if (errorMessage != null && errorMessage.isNotEmpty) ...[
              AnimatedFadeSlide(
                child: ConversionErrorBanner(
                  message: errorMessage,
                  onRetry: controller.retry,
                  onDismiss: controller.clearError,
                ),
              ),
              const SizedBox(height: 16),
            ],
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 50),
              child: ConverterPanel(
                fromCurrencyCode: controller.fromCurrency.value,
                toCurrencyCode: controller.toCurrency.value,
                currencies: controller.currencies,
                amountController: controller.amountController,
                convertedAmount: controller.formattedConvertedAmount,
                isConverting: controller.isConverting.value,
                enabled: !controller.isLoading.value,
                exchangeRateLabel: controller.exchangeRateLabel(context),
                lastUpdatedLabel: controller.lastUpdatedLabel(context),
                dayChangePercent: controller.dayChangePercent.value,
                canCopyOrShare: controller.canCopyOrShare,
                favoriteCodes: controller.favoriteCurrencies,
                onFromSelected: controller.updateFromCurrency,
                onToSelected: controller.updateToCurrency,
                onSwap: controller.swapCurrencies,
                onCalculatorTap: () => _openCalculator(context),
                onCopy: controller.copyConversionResult,
                onShare: controller.shareConversionResult,
                onToggleFavorite: controller.toggleFavorite,
              ),
            ),
            const SizedBox(height: 16),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 75),
              child: RateAdjustmentCard(
                adjustmentPercent: controller.rateAdjustmentPercent,
                onChanged: controller.setRateAdjustment,
                enabled: !controller.isLoading.value,
              ),
            ),
            const SizedBox(height: 16),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 88),
              child: QuickToolsRow(
                onTipSplit: () => controller.openTipSplit(context),
                onRateAlerts: controller.openRateAlerts,
                isEnabled: controller.conversionResult.value != null && !isBusy,
              ),
            ),
            const SizedBox(height: 20),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 100),
              child: FavoriteCurrenciesSection(
                favorites: controller.favoriteCurrencies,
                fromCurrency: controller.fromCurrency.value,
                toCurrency: controller.toCurrency.value,
                onSelected: _selectFavorite,
              ),
            ),
            const SizedBox(height: 20),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 112),
              child: MultiCurrencyBoard(
                fromCurrency: controller.fromCurrency.value,
                amountLabel: controller.multiCurrencyAmountLabel,
                results: controller.multiCurrencyResults,
                formatAmount: controller.formatAmount,
                onSelected: controller.updateToCurrency,
              ),
            ),
            const SizedBox(height: 20),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 125),
              child: PopularCurrenciesSection(
                fromCurrency: controller.fromCurrency.value,
                toCurrency: controller.toCurrency.value,
                onSelected: _selectPopular,
              ),
            ),
            const SizedBox(height: 16),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 150),
              child: AppButton(
                label: l10n.viewRateHistory,
                variant: AppButtonVariant.outlined,
                icon: Icons.show_chart_rounded,
                onPressed: () => _openHistoricalRates(),
                isEnabled: !isBusy,
              ),
            ),
            const SizedBox(height: 16),
            const AnimatedFadeSlide(
              delay: Duration(milliseconds: 200),
              child: NativeAdHomeWidget(),
            ),
            const SizedBox(height: 24),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 250),
              child: RecentConversionsSection(
                conversions: controller.recentConversions,
                decimalPlaces: controller.decimalPlaces,
                onSelected: controller.applyRecentConversion,
                onClear: controller.clearRecentConversions,
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      );
    });
  }

  void _selectFavorite(String code) {
    if (code == controller.toCurrency.value &&
        code != controller.fromCurrency.value) {
      controller.updateFromCurrency(code);
    } else if (code != controller.fromCurrency.value) {
      controller.updateToCurrency(code);
    }
  }

  void _selectPopular(String code) {
    if (code == controller.toCurrency.value) {
      controller.updateFromCurrency(code);
    } else {
      controller.updateToCurrency(code);
    }
  }

  Future<void> _openCalculator(BuildContext context) async {
    final result = await CalculatorSheet.show(
      context,
      initialValue: controller.amountController.text,
    );

    if (result != null) {
      controller.setAmountFromCalculator(result);
    }
  }

  Future<void> _openHistoricalRates() async {
    if (Get.isRegistered<AdService>()) {
      await Get.find<AdService>().showInterstitialIfReady();
    }

    await Get.toNamed(
      AppRoutes.historicalRates,
      arguments: {
        'from': controller.fromCurrency.value,
        'to': controller.toCurrency.value,
      },
    );
  }
}
