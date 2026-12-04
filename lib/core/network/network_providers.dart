import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'dio_client.dart';

part 'network_providers.g.dart';

/// Provides the shared [DioClient] instance for data sources.
@Riverpod(keepAlive: true)
DioClient dioClient(Ref ref) {
  return DioClient();
}

/// Provides the underlying [Dio] instance when direct access is required.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  return ref.watch(dioClientProvider).raw;
}
