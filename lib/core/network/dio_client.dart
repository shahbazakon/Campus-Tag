import 'dart:async';

import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../error/exceptions.dart';
import '../utils/logger.dart';

/// Lightweight Dio wrapper with logging, auth injection, error translation, and retry support.
class DioClient {
  DioClient({Dio? dio, this.authTokenProvider})
    : _dio = dio ?? Dio(_defaultBaseOptions());

  final Dio _dio;
  final Future<String?> Function()? authTokenProvider;

  void configureInterceptors() {
    _dio.interceptors.clear();
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await authTokenProvider?.call();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          AppLogger.log(
            '➡️  ${options.method} ${options.uri}',
            metadata: options.data,
          );
          handler.next(options);
        },
        onResponse: (response, handler) {
          AppLogger.log(
            '✅ ${response.statusCode} ${response.requestOptions.uri}',
          );
          handler.next(response);
        },
        onError: (dioError, handler) async {
          AppLogger.log(
            '❌ ${dioError.message}',
            metadata: dioError.response?.data,
          );
          final retryCount =
              dioError.requestOptions.extra['retryCount'] as int? ?? 0;
          if (_shouldRetry(dioError) &&
              retryCount < AppConstants.apiMaxRetries) {
            final reqOptions = dioError.requestOptions;
            reqOptions.extra['retryCount'] = retryCount + 1;
            await Future<void>.delayed(AppConstants.apiRetryDelay);
            try {
              final cloned = await _dio.fetch(reqOptions);
              return handler.resolve(cloned);
            } catch (e) {
              return handler.reject(
                DioException(
                  requestOptions: reqOptions,
                  error: _wrapError(e),
                  message: e.toString(),
                ),
              );
            }
          }
          handler.reject(
            dioError.copyWith(
              error: _wrapError(dioError),
              message: dioError.message,
            ),
          );
        },
      ),
    );
  }

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _wrapCall<T>(
      () =>
          _dio.get<T>(path, queryParameters: queryParameters, options: options),
    );
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _wrapCall<T>(
      () => _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      ),
    );
  }

  Future<Response<T>> put<T>(String path, {dynamic data, Options? options}) {
    return _wrapCall<T>(() => _dio.put<T>(path, data: data, options: options));
  }

  Future<Response<T>> delete<T>(String path, {dynamic data, Options? options}) {
    return _wrapCall<T>(
      () => _dio.delete<T>(path, data: data, options: options),
    );
  }

  Future<Response<T>> _wrapCall<T>(Future<Response<T>> Function() call) async {
    try {
      return await call();
    } on DioException catch (e, stack) {
      throw _wrapError(e, stack); // ignore: only_throw_errors
    } catch (e, stack) {
      throw _wrapError(e, stack); // ignore: only_throw_errors
    }
  }

  Exception _wrapError(Object error, [StackTrace? stack]) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      final message = error.message ?? 'Network error';
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        return NetworkException('Request timed out', statusCode: statusCode);
      }
      if (statusCode != null && statusCode >= 500) {
        return ServerException('Server unavailable', statusCode: statusCode);
      }
      if (statusCode == 401 || statusCode == 403) {
        return AuthenticationException('Unauthorized', statusCode: statusCode);
      }
      return NetworkException(message, statusCode: statusCode);
    }
    return ServerException(error.toString());
  }

  static BaseOptions _defaultBaseOptions() {
    return BaseOptions(
      baseUrl: AppConstants.apiBaseUrl,
      connectTimeout: AppConstants.apiTimeout,
      receiveTimeout: AppConstants.apiTimeout,
      sendTimeout: AppConstants.apiTimeout,
      responseType: ResponseType.json,
      followRedirects: true,
    );
  }

  bool _shouldRetry(DioException error) {
    return error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout;
  }
}
