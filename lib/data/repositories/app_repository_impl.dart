import 'package:convertiq/core/base/base_repository.dart';
import 'package:convertiq/core/errors/error_handler.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
import 'package:convertiq/core/utils/result.dart';
import 'package:convertiq/data/datasources/local/app_local_data_source.dart';
import 'package:convertiq/data/datasources/remote/app_remote_data_source.dart';
import 'package:convertiq/domain/entities/app_info.dart';
import 'package:convertiq/domain/repositories/app_repository.dart';

/// Repository implementation bridging data sources and the domain layer.
class AppRepositoryImpl extends BaseRepository implements AppRepository {
  AppRepositoryImpl({
    required AppRemoteDataSource remoteDataSource,
    required AppLocalDataSource localDataSource,
    required ConnectivityService connectivityService,
    ErrorHandler? errorHandler,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource,
        _connectivityService = connectivityService,
        _errorHandler = errorHandler ?? const ErrorHandler();

  final AppRemoteDataSource _remoteDataSource;
  final AppLocalDataSource _localDataSource;
  final ConnectivityService _connectivityService;
  final ErrorHandler _errorHandler;

  @override
  Future<AppInfo> getAppInfo() async {
    final result = await safeCall(
      () async {
        final connected = await _connectivityService.isConnected;

        if (connected) {
          try {
            final remote = await _remoteDataSource.fetchAppInfo();
            await _localDataSource.cacheAppInfo(remote);
            return remote.toEntity();
          } on AppException {
            final cached = await _localDataSource.getCachedAppInfo();
            if (cached != null) return cached.toEntity();
            rethrow;
          }
        }

        final cached = await _localDataSource.getCachedAppInfo();
        if (cached != null) return cached.toEntity();

        throw const CacheException(
          'No cached app info available offline.',
        );
      },
      errorHandler: _errorHandler,
    );

    return switch (result) {
      Success<AppInfo>(:final value) => value,
      ErrorResult<AppInfo>(:final failure) =>
        throw UnknownException(failure.message),
    };
  }
}
