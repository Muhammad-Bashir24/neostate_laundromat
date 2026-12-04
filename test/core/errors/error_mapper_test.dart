import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neostate_laundromat/core/errors/error_mapper.dart';
import 'package:neostate_laundromat/core/errors/exceptions.dart';
import 'package:neostate_laundromat/core/errors/failures.dart';

void main() {
  group('ErrorMapper', () {
    test('maps NetworkException to NetworkFailure', () {
      const exception = NetworkException('No connection');

      final failure = ErrorMapper.mapException(exception);

      expect(failure, const NetworkFailure('No connection'));
    });

    test('maps AuthException to AuthFailure with status code', () {
      const exception = AuthException('Unauthorized', 401);

      final failure = ErrorMapper.mapException(exception);

      expect(failure, const AuthFailure('Unauthorized', '401'));
    });

    test('maps ServerException to ServerFailure with status code', () {
      const exception = ServerException('Internal error', statusCode: 500);

      final failure = ErrorMapper.mapException(exception);

      expect(
        failure,
        const ServerFailure('Internal error', statusCode: 500, code: '500'),
      );
    });

    test('maps CacheException to CacheFailure', () {
      const exception = CacheException('Disk full');

      final failure = ErrorMapper.mapException(exception);

      expect(failure, const CacheFailure('Disk full'));
    });

    test('maps DioException timeout to NetworkFailure', () {
      final dioError = DioException(
        requestOptions: RequestOptions(path: '/test'),
        type: DioExceptionType.connectionTimeout,
      );

      final failure = ErrorMapper.mapException(dioError);

      expect(failure, const NetworkFailure());
    });

    test('maps DioException 401 badResponse to AuthFailure', () {
      final requestOptions = RequestOptions(path: '/profile');
      final dioError = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(
          requestOptions: requestOptions,
          statusCode: 401,
          data: {'message': 'Token expired'},
        ),
      );

      final failure = ErrorMapper.mapException(dioError);

      expect(failure, const AuthFailure('Token expired', '401'));
    });

    test('maps DioException 422 badResponse to ValidationFailure', () {
      final requestOptions = RequestOptions(path: '/orders');
      final dioError = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(
          requestOptions: requestOptions,
          statusCode: 422,
          data: {'message': 'Invalid input'},
        ),
      );

      final failure = ErrorMapper.mapException(dioError);

      expect(failure, const ValidationFailure('Invalid input', code: '422'));
    });
  });
}
