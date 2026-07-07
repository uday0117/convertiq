import 'package:convertiq/core/utils/logger.dart';
import 'package:dio/dio.dart';

/// Logs HTTP request and response details in debug mode.
final class LoggingInterceptor extends Interceptor {
  static const _tag = 'HTTP';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.debug(
      '--> ${options.method} ${options.uri}',
      tag: _tag,
    );

    if (options.data != null) {
      AppLogger.debug('Body: ${options.data}', tag: _tag);
    }

    if (options.queryParameters.isNotEmpty) {
      AppLogger.debug('Query: ${options.queryParameters}', tag: _tag);
    }

    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    AppLogger.debug(
      '<-- ${response.statusCode} ${response.requestOptions.uri}',
      tag: _tag,
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.warning(
      '<-- ${err.response?.statusCode ?? 'ERR'} ${err.requestOptions.uri}: '
      '${err.message ?? err.type.name}',
      tag: _tag,
    );
    handler.next(err);
  }
}
