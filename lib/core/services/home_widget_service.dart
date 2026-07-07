import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

/// Syncs live conversion data to the Android/iOS home screen widget.
abstract final class HomeWidgetService {
  static const _tag = 'HomeWidgetService';
  static const androidWidgetName = 'ConvertiqWidgetProvider';
  static const iosWidgetName = 'ConvertiqWidget';

  static Future<void> initialize() async {
    if (kIsWeb) return;

    try {
      await HomeWidget.setAppGroupId('group.com.ukrsolutions.convertiq');
      await HomeWidget.registerInteractivityCallback(_backgroundCallback);
      AppLogger.info('Home widget initialized', tag: _tag);
    } catch (error, stackTrace) {
      AppLogger.error(
        'Home widget init failed',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  static Future<void> update({
    required String fromCurrency,
    required String toCurrency,
    required String amount,
    required String convertedAmount,
    required String rate,
    required String updatedAt,
  }) async {
    if (kIsWeb) return;

    try {
      await HomeWidget.saveWidgetData<String>('from_currency', fromCurrency);
      await HomeWidget.saveWidgetData<String>('to_currency', toCurrency);
      await HomeWidget.saveWidgetData<String>('amount', amount);
      await HomeWidget.saveWidgetData<String>(
        'converted_amount',
        convertedAmount,
      );
      await HomeWidget.saveWidgetData<String>('rate', rate);
      await HomeWidget.saveWidgetData<String>('updated_at', updatedAt);
      await HomeWidget.saveWidgetData<String>(
        'app_name',
        AppConstants.appName,
      );

      await HomeWidget.updateWidget(
        androidName: androidWidgetName,
        iOSName: iosWidgetName,
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Home widget update failed',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  @pragma('vm:entry-point')
  static Future<void> _backgroundCallback(Uri? uri) async {
    if (uri?.host == 'refresh') {
      AppLogger.info('Widget refresh requested', tag: _tag);
    }
  }
}
