/// Base exception type for data-layer error handling.
sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

final class ServerException extends AppException {
  const ServerException([super.message = 'Server error occurred']);
}

final class CacheException extends AppException {
  const CacheException([super.message = 'Cache error occurred']);
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

final class TimeoutException extends AppException {
  const TimeoutException([super.message = 'Request timed out']);
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized access']);
}

final class ForbiddenException extends AppException {
  const ForbiddenException([super.message = 'Access forbidden']);
}

final class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Resource not found']);
}

final class ValidationException extends AppException {
  const ValidationException([super.message = 'Validation failed']);
}

final class ParseException extends AppException {
  const ParseException([super.message = 'Failed to parse response']);
}

final class UnknownException extends AppException {
  const UnknownException([super.message = 'An unexpected error occurred']);
}
