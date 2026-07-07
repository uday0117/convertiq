/// A single row in the multi-currency quick compare board.
class MultiCurrencyResult {
  const MultiCurrencyResult({
    required this.code,
    required this.rate,
    required this.convertedAmount,
  });

  final String code;
  final double rate;
  final double convertedAmount;
}
