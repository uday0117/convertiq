import 'package:convertiq/data/models/model.dart';
import 'package:convertiq/domain/entities/app_info.dart';

class AppInfoModel extends Model {
  const AppInfoModel({
    required this.name,
    required this.version,
  });

  factory AppInfoModel.fromJson(Map<String, dynamic> json) {
    return AppInfoModel(
      name: json['name'] as String,
      version: json['version'] as String,
    );
  }

  final String name;
  final String version;

  Map<String, dynamic> toJson() => {
        'name': name,
        'version': version,
      };

  @override
  AppInfo toEntity() => AppInfo(name: name, version: version);
}
