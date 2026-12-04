import 'package:dio/dio.dart';

import 'exceptions.dart';
import 'failures.dart';

/// Maps infrastructure exceptions and [DioException]s into domain [Failure]s.
abstract final class ErrorMapper {
  static Failure mapException(Object error) {
    return switch (error) {
      Failure() => error,
      NetworkException(:final message) => NetworkFailure(message),
      AuthException(:final message, :final statusCode) =>
        AuthFailure(message, statusCode?.toString()),
      ServerException(:final message, :final statusCode) => ServerFailure(
          message,
          statusCode: statusCode,
          code: statusCode?.toString(),
        ),
      CacheException(:final message) => CacheFailure(message),
      UnexpectedException(:final message) => UnexpectedFailure(message),
      DioException() => mapDioException(error),
      _ => UnexpectedFailure(error.toString()),
    };
  }

  static Failure mapDioException(DioException error) {
    final inner = error.error;
    if (inner is AppException) {
      return mapException(inner);
    }

    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.transformTimeout ||
      DioExceptionType.connectionError =>
        const NetworkFailure(),
      DioExceptionType.badResponse => _mapBadResponse(error.response),
      DioExceptionType.cancel =>
        const UnexpectedFailure('Request was cancelled.'),
      DioExceptionType.badCertificate ||
      DioExceptionType.unknown =>
        const UnexpectedFailure(),
    };
  }

  static Failure _mapBadResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final message = _extractMessage(response?.data) ??
        response?.statusMessage ??
        'Server error occurred.';

    if (statusCode == 401 || statusCode == 403) {
      return AuthFailure(message, statusCode.toString());
    }
    if (statusCode == 422) {
      return ValidationFailure(message, code: statusCode.toString());
    }
    return ServerFailure(
      message,
      statusCode: statusCode,
      code: statusCode?.toString(),
    );
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
    }
    return null;
  }
}
