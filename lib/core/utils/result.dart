import 'package:convertiq/core/errors/failures.dart';

/// Lightweight result type for operations that can fail.
sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isError => this is ErrorResult<T>;

  T? get valueOrNull => switch (this) {
        Success<T>(:final value) => value,
        _ => null,
      };

  Failure? get failureOrNull => switch (this) {
        ErrorResult<T>(:final failure) => failure,
        _ => null,
      };

  Result<R> map<R>(R Function(T value) transform) {
    return switch (this) {
      Success<T>(:final value) => Success(transform(value)),
      ErrorResult<T>(:final failure) => ErrorResult(failure),
    };
  }

  Future<Result<R>> mapAsync<R>(Future<R> Function(T value) transform) async {
    return switch (this) {
      Success<T>(:final value) => Success(await transform(value)),
      ErrorResult<T>(:final failure) => ErrorResult(failure),
    };
  }
}

final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

final class ErrorResult<T> extends Result<T> {
  const ErrorResult(this.failure);

  final Failure failure;
}
