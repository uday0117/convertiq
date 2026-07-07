extension NullableStringExtension on String? {
  bool get isNullOrEmpty => this == null || this!.trim().isEmpty;

  bool get isNotNullOrEmpty => !isNullOrEmpty;

  String orEmpty() => this ?? '';

  String capitalize() {
    final value = this;
    if (value == null || value.isEmpty) return '';
    return '${value[0].toUpperCase()}${value.substring(1)}';
  }
}

extension StringExtension on String {
  bool get isBlank => trim().isEmpty;

  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$suffix';
  }
}

extension MapExtension on Map<String, dynamic> {
  T? getValue<T>(String key) {
    final value = this[key];
    return value is T ? value : null;
  }
}

extension DateTimeExtension on DateTime {
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  String toIsoDate() {
    return toIso8601String().split('T').first;
  }
}

extension IterableExtension<T> on Iterable<T> {
  T? firstWhereOrNull(bool Function(T element) test) {
    for (final element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}

extension FutureExtension<T> on Future<T> {
  Future<T> withMinimumDelay(Duration duration) async {
    final results = await Future.wait([
      this,
      Future<void>.delayed(duration),
    ]);
    return results.first as T;
  }
}
