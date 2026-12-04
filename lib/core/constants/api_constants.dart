/// Network and API-wide constants.
abstract final class ApiConstants {
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);

  static const String contentTypeJson = 'application/json';
  static const String acceptHeader = 'Accept';
  static const String authorizationHeader = 'Authorization';
}
