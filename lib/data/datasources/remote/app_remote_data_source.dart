import 'package:convertiq/data/models/app_info_model.dart';

/// Contract for remote data sources.
///
/// Implement HTTP/API calls here when integrating with a backend.
abstract class AppRemoteDataSource {
  Future<AppInfoModel> fetchAppInfo();
}
