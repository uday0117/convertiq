import 'package:convertiq/domain/entities/app_info.dart';

/// Contract for app-level data access.
///
/// Implementations live in the data layer.
abstract class AppRepository {
  Future<AppInfo> getAppInfo();
}
