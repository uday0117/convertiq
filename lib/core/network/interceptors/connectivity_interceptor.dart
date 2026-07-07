import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
import 'package:dio/dio.dart';

/// Blocks outbound requests when the device has no network connection.
final class ConnectivityInterceptor extends Interceptor {
  ConnectivityInterceptor(this._connectivityService);

  final ConnectivityService _connectivityService;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final connected = await _connectivityService.isConnected;
    if (!connected) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: const NetworkException(),
          message: 'No internet connection',
        ),
      );
      return;
    }

    handler.next(options);
  }
}
