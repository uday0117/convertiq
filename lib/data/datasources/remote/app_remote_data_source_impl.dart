import 'package:convertiq/core/constants/api_constants.dart';
import 'package:convertiq/core/constants/app_constants.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/network/api_client.dart';
import 'package:convertiq/core/utils/logger.dart';
import 'package:convertiq/data/datasources/remote/app_remote_data_source.dart';
import 'package:convertiq/data/models/app_info_model.dart';

/// Remote data source backed by the shared [ApiClient].
final class AppRemoteDataSourceImpl implements AppRemoteDataSource {
  AppRemoteDataSourceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;
  static const _tag = 'AppRemoteDataSource';

  @override
  Future<AppInfoModel> fetchAppInfo() async {
    try {
      return await _apiClient.get<AppInfoModel>(
        ApiConstants.appInfo,
        parser: (data) {
          if (data is! Map<String, dynamic>) {
            throw const ParseException('Invalid app info response');
          }
          return AppInfoModel.fromJson(data);
        },
      );
    } on AppException catch (error) {
      AppLogger.warning(
        'Using fallback app info: ${error.message}',
        tag: _tag,
      );

      return const AppInfoModel(
        name: AppConstants.appName,
        version: AppConstants.appVersion,
      );
    } catch (error, stackTrace) {
      AppLogger.error(
        'Failed to fetch app info, using fallback',
        tag: _tag,
        error: error,
        stackTrace: stackTrace,
      );

      return const AppInfoModel(
        name: AppConstants.appName,
        version: AppConstants.appVersion,
      );
    }
  }
}
