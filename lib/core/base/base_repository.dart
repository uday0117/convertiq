import 'package:convertiq/core/errors/error_handler.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/errors/failures.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:convertiq/core/utils/result.dart';

/// Base contract for all repository implementations in the data layer.
abstract class BaseRepository {
  const BaseRepository();

  /// Executes an action and maps thrown errors to [Failure].
  Future<Result<T>> safeCall<T>(
    Future<T> Function() action, {
    ErrorHandler errorHandler = const ErrorHandler(),
  }) async {
    try {
      final result = await action();
      return Success(result);
    } on AppException catch (error, stackTrace) {
      AppLogger.error(
        'Repository exception',
        error: error,
        stackTrace: stackTrace,
      );
      return ErrorResult(errorHandler.mapExceptionToFailure(error));
    } catch (error, stackTrace) {
      AppLogger.error(
        'Repository error',
        error: error,
        stackTrace: stackTrace,
      );
      return ErrorResult(errorHandler.mapToFailure(error));
    }
  }

  /// Executes an action and rethrows mapped [AppException] instances.
  Future<T> guard<T>(
    Future<T> Function() action, {
    ErrorHandler errorHandler = const ErrorHandler(),
  }) async {
    try {
      return await action();
    } on AppException {
      rethrow;
    } catch (error, stackTrace) {
      AppLogger.error(
        'Repository guard error',
        error: error,
        stackTrace: stackTrace,
      );
      throw errorHandler.mapException(error);
    }
  }
}
