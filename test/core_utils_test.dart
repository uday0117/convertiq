import 'package:convertiq/core/utils/calculator_engine.dart';
import 'package:convertiq/core/utils/number_formatter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CalculatorEngine', () {
    test('performs chained arithmetic', () {
      final calculator = CalculatorEngine();

      calculator.inputDigit('1');
      calculator.inputDigit('0');
      calculator.inputOperator('+');
      calculator.inputDigit('5');
      calculator.calculate();

      expect(calculator.display, '15');
      expect(calculator.result, 15);
    });

    test('handles decimal input', () {
      final calculator = CalculatorEngine();

      calculator.inputDigit('1');
      calculator.inputDecimal();
      calculator.inputDigit('5');
      calculator.inputOperator('×');
      calculator.inputDigit('2');
      calculator.calculate();

      expect(calculator.result, 3);
    });

    test('clear resets state', () {
      final calculator = CalculatorEngine()
        ..inputDigit('9')
        ..clear();

      expect(calculator.display, '0');
      expect(calculator.result, 0);
    });
  });

  group('NumberFormatter', () {
    test('formats amounts with grouping and decimals', () {
      final formatted = NumberFormatter.formatAmount(
        1234567.891,
        decimalPlaces: 2,
        locale: 'en_US',
      );

      expect(formatted, '1,234,567.89');
    });

    test('formats rates without grouping', () {
      final formatted = NumberFormatter.formatRate(
        1234.5678,
        decimalPlaces: 4,
        locale: 'en_US',
      );

      expect(formatted, '1234.5678');
    });

    test('returns relative time labels', () {
      final label = NumberFormatter.formatRelativeTime(
        DateTime.now().subtract(const Duration(minutes: 3)),
      );

      expect(label, '3m ago');
    });
  });
}
