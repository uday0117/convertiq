import 'package:convertiq/app/routes/app_routes.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/services/ad_service.dart';
import 'package:convertiq/core/widgets/ads/banner_ad_widget.dart';
import 'package:convertiq/core/widgets/ads/native_ad_home_widget.dart';
import 'package:convertiq/core/widgets/animated_fade_slide.dart';
import 'package:convertiq/core/widgets/app_button.dart';
import 'package:convertiq/core/widgets/app_card.dart';
import 'package:convertiq/core/widgets/app_scaffold.dart';
import 'package:convertiq/core/widgets/empty_state.dart';
import 'package:convertiq/core/widgets/skeletons/currency_view_skeleton.dart';
import 'package:convertiq/features/currency/controllers/currency_controller.dart';
import 'package:convertiq/features/currency/widgets/amount_input_field.dart';
import 'package:convertiq/features/currency/widgets/calculator_sheet.dart';
import 'package:convertiq/features/currency/widgets/conversion_error_banner.dart';
import 'package:convertiq/features/currency/widgets/conversion_result_display.dart';
import 'package:convertiq/features/currency/widgets/currency_selector.dart';
import 'package:convertiq/features/currency/widgets/offline_banner.dart';
import 'package:convertiq/features/currency/widgets/recent_conversions_section.dart';
import 'package:convertiq/features/currency/widgets/swap_currencies_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Main currency converter screen.
class CurrencyView extends GetView<CurrencyController> {
  const CurrencyView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: AppConstants.appName,
      padding: false,
      actions: [
        IconButton(
          tooltip: 'Settings',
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
              title: 'Unable to load currencies',
              message: controller.errorMessage.value,
              icon: Icons.currency_exchange_rounded,
              actionLabel: 'Retry',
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
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AmountInputField(
                      controller: controller.amountController,
                      enabled: !controller.isLoading.value,
                      onCalculatorTap: () => _openCalculator(context),
                    ),
                    const SizedBox(height: 20),
                    CurrencySelector(
                      label: 'From',
                      selectedCode: controller.fromCurrency.value,
                      currencies: controller.currencies,
                      onSelected: controller.updateFromCurrency,
                      enabled: !controller.isLoading.value,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 100),
              child: SwapCurrenciesButton(
                onPressed: controller.swapCurrencies,
                enabled: !isBusy,
              ),
            ),
            const SizedBox(height: 12),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 150),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ConversionResultDisplay(
                      amount: controller.formattedConvertedAmount,
                      currencyCode: controller.toCurrency.value,
                      isLoading: controller.isConverting.value,
                      exchangeRateLabel: controller.exchangeRateLabel,
                      lastUpdatedLabel: controller.lastUpdatedLabel,
                      canCopyOrShare: controller.canCopyOrShare,
                      onCopy: controller.copyConversionResult,
                      onShare: controller.shareConversionResult,
                    ),
                    const SizedBox(height: 20),
                    CurrencySelector(
                      label: 'To',
                      selectedCode: controller.toCurrency.value,
                      currencies: controller.currencies,
                      onSelected: controller.updateToCurrency,
                      enabled: !controller.isLoading.value,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 200),
              child: AppButton(
                label: 'View rate history',
                variant: AppButtonVariant.outlined,
                icon: Icons.show_chart_rounded,
                onPressed: () => _openHistoricalRates(),
                isEnabled: !isBusy,
              ),
            ),
            const SizedBox(height: 16),
            const AnimatedFadeSlide(
              delay: Duration(milliseconds: 250),
              child: NativeAdHomeWidget(),
            ),
            const SizedBox(height: 24),
            AnimatedFadeSlide(
              delay: const Duration(milliseconds: 300),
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
