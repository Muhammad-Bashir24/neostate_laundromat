import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:neostate_laundromat/core/network/dio_client.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late DioClient dioClient;

  setUp(() {
    mockDio = MockDio();
    dioClient = DioClient(dio: mockDio);
  });

  group('DioClient', () {
    test('delegates GET requests to underlying Dio instance', () async {
      final requestOptions = RequestOptions(path: '/health');
      final expectedResponse = Response<Map<String, dynamic>>(
        requestOptions: requestOptions,
        statusCode: 200,
        data: {'status': 'ok'},
      );

      when(
        () => mockDio.get<Map<String, dynamic>>(
          '/health',
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => expectedResponse);

      final response = await dioClient.get<Map<String, dynamic>>('/health');

      expect(response.statusCode, 200);
      expect(response.data, {'status': 'ok'});
      verify(
        () => mockDio.get<Map<String, dynamic>>(
          '/health',
          queryParameters: any(named: 'queryParameters'),
          options: any(named: 'options'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });
}
