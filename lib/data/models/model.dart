/// Base contract for data transfer objects.
abstract class Model {
  const Model();

  /// Converts this model to its corresponding domain entity.
  dynamic toEntity();
}
