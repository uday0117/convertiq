import 'package:convertiq/core/config/analytics_events.dart';
import 'package:convertiq/core/services/analytics_service.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockFirebaseAnalytics extends Mock implements FirebaseAnalytics {}

void main() {
  late _MockFirebaseAnalytics analytics;
  late AnalyticsService service;

  setUp(() {
    analytics = _MockFirebaseAnalytics();
    service = AnalyticsService(analytics);

    when(
      () => analytics.logEvent(
        name: any(named: 'name'),
        parameters: any(named: 'parameters'),
      ),
    ).thenAnswer((_) async {});

    when(
      () => analytics.logScreenView(screenName: any(named: 'screenName')),
    ).thenAnswer((_) async {});
  });

  test('logCurrencyConverted sends expected event', () async {
    await service.logCurrencyConverted(from: 'USD', to: 'EUR', amount: 100);

    verify(
      () => analytics.logEvent(
        name: AnalyticsEvents.currencyConverted,
        parameters: {
          AnalyticsEvents.fromCurrency: 'USD',
          AnalyticsEvents.toCurrency: 'EUR',
          AnalyticsEvents.amount: 100,
        },
      ),
    ).called(1);
  });

  test('logHistoricalRatesViewed sends period parameter', () async {
    await service.logHistoricalRatesViewed(
      from: 'GBP',
      to: 'USD',
      period: 'thirtyDays',
    );

    verify(
      () => analytics.logEvent(
        name: AnalyticsEvents.historicalRatesViewed,
        parameters: {
          AnalyticsEvents.fromCurrency: 'GBP',
          AnalyticsEvents.toCurrency: 'USD',
          AnalyticsEvents.period: 'thirtyDays',
        },
      ),
    ).called(1);
  });
}
