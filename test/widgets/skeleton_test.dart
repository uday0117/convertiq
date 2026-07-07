import 'package:convertiq/core/widgets/skeletons/currency_view_skeleton.dart';
import 'package:convertiq/core/widgets/skeletons/historical_rates_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('CurrencyViewSkeleton renders placeholder layout', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: CurrencyViewSkeleton(),
          ),
        ),
      ),
    );

    expect(find.byType(CurrencyViewSkeleton), findsOneWidget);
    expect(find.byType(Card), findsWidgets);
  });

  testWidgets('HistoricalRatesSkeleton renders chart placeholder', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: HistoricalRatesSkeleton()),
      ),
    );

    expect(find.byType(HistoricalRatesSkeleton), findsOneWidget);
    expect(find.byType(Card), findsWidgets);
  });
}
