import 'package:convertiq/core/constants/api_constants.dart';
import 'package:convertiq/core/errors/error_handler.dart';
import 'package:convertiq/core/errors/exceptions.dart';
import 'package:convertiq/core/network/interceptors/connectivity_interceptor.dart';
import 'package:convertiq/core/network/interceptors/logging_interceptor.dart';
import 'package:convertiq/core/services/connectivity_service.dart';
import 'package:dio/dio.dart';

/// Type-safe HTTP client built on Dio.
abstract class ApiClient {
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  });

  Future<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  });

  Future<T> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  });

  Future<T> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  });

  Future<T> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  });
}

/// Dio-backed implementation with shared interceptors and error mapping.
final class ApiClientImpl implements ApiClient {
  ApiClientImpl({
    required ConnectivityService connectivityService,
    required ErrorHandler errorHandler,
    Dio? dio,
    String? baseUrl,
  })  : _errorHandler = errorHandler,
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl ?? ApiConstants.baseUrl,
                connectTimeout: ApiConstants.connectTimeout,
                receiveTimeout: ApiConstants.receiveTimeout,
                headers: {
                  'Content-Type': ApiConstants.contentType,
                  'Accept': ApiConstants.accept,
                },
              ),
            ) {
    _dio.interceptors.addAll([
      LoggingInterceptor(),
      ConnectivityInterceptor(connectivityService),
    ]);
  }

  final Dio _dio;
  final ErrorHandler _errorHandler;

  @override
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  }) {
    return _request<T>(
      () => _dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
        options: options,
      ),
      parser: parser,
    );
  }

  @override
  Future<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  }) {
    return _request<T>(
      () => _dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
      parser: parser,
    );
  }

  @override
  Future<T> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  }) {
    return _request<T>(
      () => _dio.put<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
      parser: parser,
    );
  }

  @override
  Future<T> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  }) {
    return _request<T>(
      () => _dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
      parser: parser,
    );
  }

  @override
  Future<T> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    T Function(dynamic data)? parser,
  }) {
    return _request<T>(
      () => _dio.patch<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
      parser: parser,
    );
  }

  Future<T> _request<T>(
    Future<Response<dynamic>> Function() request, {
    T Function(dynamic data)? parser,
  }) async {
    try {
      final response = await request();
      final data = response.data;

      if (parser != null) {
        return parser(data);
      }

      return data as T;
    } on AppException {
      rethrow;
    } on DioException catch (error) {
      throw _errorHandler.mapDioException(error);
    } catch (error) {
      throw _errorHandler.mapException(error);
    }
  }
}
