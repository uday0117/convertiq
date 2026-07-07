import 'package:convertiq/core/utils/extensions.dart';

/// Builds deterministic Hive cache keys for exchange rate queries.
abstract final class CacheKeyBuilder {
  static String latestRates({String? base, List<String>? symbols}) {
    return _buildKey('latest', base: base, symbols: symbols);
  }

  static String historicalRates({
    required DateTime date,
    String? base,
    List<String>? symbols,
  }) {
    return _buildKey(
      'historical',
      base: base,
      symbols: symbols,
      date: date.toIsoDate(),
    );
  }

  static String timeSeriesRates({
    required DateTime startDate,
    DateTime? endDate,
    String? base,
    List<String>? symbols,
  }) {
    final endSegment = endDate?.toIsoDate() ?? '';
    return _buildKey(
      'timeseries',
      base: base,
      symbols: symbols,
      date: '${startDate.toIsoDate()}..$endSegment',
    );
  }

  static String _buildKey(
    String prefix, {
    String? base,
    List<String>? symbols,
    String? date,
  }) {
    final normalizedBase = base?.toUpperCase().orEmpty() ?? 'DEFAULT';
    final normalizedSymbols = (symbols ?? [])
        .map((symbol) => symbol.toUpperCase())
        .toList()
      ..sort();
    final symbolsSegment =
        normalizedSymbols.isEmpty ? 'ALL' : normalizedSymbols.join(',');
    final dateSegment = date ?? '';

    return '$prefix|$dateSegment|$normalizedBase|$symbolsSegment';
  }
}
