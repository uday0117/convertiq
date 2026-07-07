/// Frankfurter exchange rate API constants.
///
/// Docs: https://frankfurter.dev/v1/
abstract final class FrankfurterConstants {
  static const String baseUrl = 'https://api.frankfurter.dev';

  static const String latestRates = '/v1/latest';
  static const String currencies = '/v1/currencies';

  /// Dio client tag used to distinguish the Frankfurter [ApiClient] instance.
  static const String apiClientTag = 'frankfurter';
}
