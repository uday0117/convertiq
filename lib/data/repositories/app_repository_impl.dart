import 'package:convertiq/core/base/base_repository.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/domain/entities/app_info.dart';
import 'package:convertiq/domain/repositories/app_repository.dart';

/// Repository implementation bridging data sources and the domain layer.
class AppRepositoryImpl extends BaseRepository implements AppRepository {
  @override
  Future<AppInfo> getAppInfo() async {
    // App metadata is bundled locally; no remote backend is configured.
    return const AppInfo(
      name: AppConstants.appName,
      version: AppConstants.appVersion,
    );
  }
}
