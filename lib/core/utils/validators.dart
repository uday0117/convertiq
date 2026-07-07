/// Common string validation helpers.
abstract final class Validators {
  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  static bool hasMinLength(String? value, int minLength) {
    return value != null && value.trim().length >= minLength;
  }

  static bool hasMaxLength(String? value, int maxLength) {
    return value != null && value.trim().length <= maxLength;
  }

  static bool isValidEmail(String? value) {
    return value != null && _emailRegex.hasMatch(value.trim());
  }

  static bool isNumeric(String? value) {
    if (value == null || value.trim().isEmpty) return false;
    return double.tryParse(value.trim()) != null;
  }

  static bool isInRange(num? value, num min, num max) {
    if (value == null) return false;
    return value >= min && value <= max;
  }
}
