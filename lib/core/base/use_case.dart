/// Contract for all domain use cases.
///
/// [T] is the return type and [Params] is the input parameter type.
abstract class UseCase<T, Params> {
  Future<T> call(Params params);
}

/// Use this when a use case does not require parameters.
class NoParams {
  const NoParams();
}
