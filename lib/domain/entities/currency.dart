import 'package:convertiq/domain/entities/entity.dart';

/// A supported currency with its ISO code and display name.
class Currency extends Entity {
  const Currency({
    required this.code,
    required this.name,
  });

  final String code;
  final String name;
}
