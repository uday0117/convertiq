/// Basic arithmetic calculator used by the built-in amount calculator.
class CalculatorEngine {
  String _display = '0';
  double? _storedValue;
  String? _pendingOperator;
  bool _waitingForOperand = false;

  String get display => _display;

  void inputDigit(String digit) {
    if (_waitingForOperand || _display == '0') {
      _display = digit;
      _waitingForOperand = false;
      return;
    }

    _display = '$_display$digit';
  }

  void inputDecimal() {
    if (_waitingForOperand) {
      _display = '0.';
      _waitingForOperand = false;
      return;
    }

    if (!_display.contains('.')) {
      _display = '$_display.';
    }
  }

  void inputOperator(String operator) {
    final currentValue = _parseDisplay();
    if (currentValue == null) {
      clear();
      return;
    }

    if (_storedValue != null && _pendingOperator != null && !_waitingForOperand) {
      _storedValue = _apply(_storedValue!, currentValue, _pendingOperator!);
      _display = _formatResult(_storedValue!);
    } else {
      _storedValue = currentValue;
    }

    _pendingOperator = operator;
    _waitingForOperand = true;
  }

  void calculate() {
    final currentValue = _parseDisplay();
    if (_storedValue == null ||
        _pendingOperator == null ||
        currentValue == null ||
        _waitingForOperand) {
      return;
    }

    final result = _apply(_storedValue!, currentValue, _pendingOperator!);
    _display = _formatResult(result);
    _storedValue = null;
    _pendingOperator = null;
    _waitingForOperand = true;
  }

  void clear() {
    _display = '0';
    _storedValue = null;
    _pendingOperator = null;
    _waitingForOperand = false;
  }

  void backspace() {
    if (_waitingForOperand) return;

    if (_display.length <= 1 || (_display.length == 2 && _display.startsWith('-'))) {
      _display = '0';
      return;
    }

    _display = _display.substring(0, _display.length - 1);
  }

  void toggleSign() {
    if (_display == '0') return;

    if (_display.startsWith('-')) {
      _display = _display.substring(1);
    } else {
      _display = '-$_display';
    }
  }

  double? get result => _parseDisplay();

  double? _parseDisplay() {
    if (_display == '.' || _display == '-.' || _display.endsWith('.')) {
      return double.tryParse(_display.replaceAll(RegExp(r'\.$'), ''));
    }
    return double.tryParse(_display);
  }

  double _apply(double left, double right, String operator) {
    switch (operator) {
      case '+':
        return left + right;
      case '-':
        return left - right;
      case '×':
        return left * right;
      case '÷':
        if (right == 0) {
          throw CalculatorException('Cannot divide by zero');
        }
        return left / right;
      default:
        return right;
    }
  }

  String _formatResult(double value) {
    if (value.isInfinite || value.isNaN) return '0';

    if (value == value.roundToDouble() && value.abs() < 1e12) {
      return value.round().toString();
    }

    final formatted = value.toStringAsFixed(8);
    return formatted
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }
}

class CalculatorException implements Exception {
  const CalculatorException(this.message);

  final String message;

  @override
  String toString() => message;
}
