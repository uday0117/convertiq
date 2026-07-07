import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/errors/failures.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:dio/dio.dart';

/// Centralized mapper between exceptions, failures, and Dio errors.
final class ErrorHandler {
  const ErrorHandler();

  /// Maps any thrown object to a domain [Failure].
  Failure mapToFailure(Object error) {
    if (error is Failure) return error;
    if (error is AppException) return mapExceptionToFailure(error);
    if (error is DioException) return mapExceptionToFailure(mapDioException(error));

    AppLogger.error('Unhandled error', error: error);
    return UnknownFailure(error.toString());
  }

  /// Maps data-layer exceptions to domain failures.
  Failure mapExceptionToFailure(AppException exception) {
    return switch (exception) {
      ServerException() => ServerFailure(exception.message),
      CacheException() => CacheFailure(exception.message),
      NetworkException() => NetworkFailure(exception.message),
      TimeoutException() => TimeoutFailure(exception.message),
      UnauthorizedException() => UnauthorizedFailure(exception.message),
      ForbiddenException() => ForbiddenFailure(exception.message),
      NotFoundException() => NotFoundFailure(exception.message),
      ValidationException() => ValidationFailure(exception.message),
      ParseException() => ParseFailure(exception.message),
      UnknownException() => UnknownFailure(exception.message),
    };
  }

  /// Maps Dio errors to typed [AppException] instances.
  AppException mapDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();

      case DioExceptionType.connectionError:
        if (error.error is AppException) {
          return error.error! as AppException;
        }
        return const NetworkException();

      case DioExceptionType.badResponse:
        return _mapBadResponse(error.response);

      case DioExceptionType.cancel:
        return const UnknownException('Request was cancelled');

      case DioExceptionType.badCertificate:
        return const NetworkException('Invalid SSL certificate');

      case DioExceptionType.transformTimeout:
        return const TimeoutException('Response transform timed out');

      case DioExceptionType.unknown:
        return UnknownException(error.message ?? 'Unknown network error');
    }
  }

  /// Maps any thrown object to a data-layer [AppException].
  AppException mapException(Object error) {
    if (error is AppException) return error;
    if (error is DioException) return mapDioException(error);
    return UnknownException(error.toString());
  }

  AppException _mapBadResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final message = _extractErrorMessage(response?.data);

    return switch (statusCode) {
      400 || 422 => ValidationException(message),
      401 => UnauthorizedException(message),
      403 => ForbiddenException(message),
      404 => NotFoundException(message),
      500 || 502 || 503 => ServerException(message),
      _ => ServerException(message),
    };
  }

  String _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'] ?? data['detail'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    }

    if (data is String && data.isNotEmpty) {
      return data;
    }

    return 'Server error occurred';
  }
}
