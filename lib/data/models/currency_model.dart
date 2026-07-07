import 'package:convertiq/data/models/model.dart';
import 'package:convertiq/domain/entities/currency.dart';

class CurrencyModel extends Model {
  const CurrencyModel({
    required this.code,
    required this.name,
  });

  factory CurrencyModel.fromEntry(String code, String name) {
    return CurrencyModel(code: code, name: name);
  }

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    return CurrencyModel(
      code: json['code'] as String,
      name: json['name'] as String,
    );
  }

  factory CurrencyModel.fromEntity(Currency entity) {
    return CurrencyModel(code: entity.code, name: entity.name);
  }

  final String code;
  final String name;

  Map<String, dynamic> toJson() => {
        'code': code,
        'name': name,
      };

  @override
  Currency toEntity() => Currency(code: code, name: name);
}
