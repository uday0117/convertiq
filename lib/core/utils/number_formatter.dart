import 'package:intl/intl.dart';

/// Locale-aware number formatting for currency amounts and rates.
abstract final class NumberFormatter {
  static String formatAmount(
    double value, {
    int decimalPlaces = 2,
    bool useGrouping = true,
    String? locale,
  }) {
    final formatter = NumberFormat.decimalPattern(locale)
      ..minimumFractionDigits = decimalPlaces
      ..maximumFractionDigits = decimalPlaces;

    if (!useGrouping) {
      formatter.turnOffGrouping();
    }

    return formatter.format(value);
  }

  static String formatRate(
    double value, {
    int decimalPlaces = 2,
    String? locale,
  }) {
    return formatAmount(
      value,
      decimalPlaces: decimalPlaces,
      useGrouping: false,
      locale: locale,
    );
  }

  static String formatCompactDate(DateTime date) {
    return DateFormat.yMMMd().format(date);
  }

  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    }
    if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    }
    if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    }

    return formatCompactDate(dateTime);
  }

  /// Strips grouping separators so parsed values remain valid for input fields.
  static String toPlainDecimal(String formattedValue) {
    return formattedValue.replaceAll(RegExp(r'[^\d.-]'), '');
  }
}
