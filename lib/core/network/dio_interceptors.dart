import 'package:dio/dio.dart';

import '../constants/env_config.dart';
import '../errors/exceptions.dart';
import '../utils/app_logger.dart';

/// Logs outgoing HTTP requests, responses, and errors when enabled.
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (EnvConfig.enableNetworkLogs && !EnvConfig.isProduction) {
      AppLogger.debug(
        '--> ${options.method} ${options.uri}',
        name: 'HTTP',
      );
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (EnvConfig.enableNetworkLogs && !EnvConfig.isProduction) {
      AppLogger.debug(
        '<-- ${response.statusCode} ${response.requestOptions.uri}',
        name: 'HTTP',
      );
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (EnvConfig.enableNetworkLogs && !EnvConfig.isProduction) {
      AppLogger.warning(
        '<-- ERROR ${err.response?.statusCode ?? err.type.name} '
        '${err.requestOptions.uri}: ${err.message}',
        name: 'HTTP',
        error: err,
      );
    }
    super.onError(err, handler);
  }
}

/// Normalizes [DioException]s by attaching a typed [AppException] to `error`.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final AppException appException = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.transformTimeout ||
      DioExceptionType.connectionError =>
        NetworkException(err.message ?? 'Network connection error.', err),
      DioExceptionType.badResponse => _mapBadResponse(err.response, err),
      DioExceptionType.cancel =>
        UnexpectedException('Request was cancelled.', err),
      DioExceptionType.badCertificate ||
      DioExceptionType.unknown =>
        UnexpectedException(err.message ?? 'Unexpected network error.', err),
    };

    handler.next(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: appException,
        message: appException.message,
      ),
    );
  }

  AppException _mapBadResponse(
    Response<dynamic>? response,
    DioException originalError,
  ) {
    final statusCode = response?.statusCode;
    final message = _extractMessage(response?.data) ??
        response?.statusMessage ??
        'Server error occurred.';

    if (statusCode == 401 || statusCode == 403) {
      return AuthException(message, statusCode, originalError);
    }

    return ServerException(
      message,
      statusCode: statusCode,
      cause: originalError,
    );
  }

  String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    }
    return null;
  }
}
