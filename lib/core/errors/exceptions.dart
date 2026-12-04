/// Base class for infrastructure-layer exceptions.
///
/// Exceptions are thrown by data sources and mapped into domain [Failure]
/// instances at the repository boundary.
sealed class AppException implements Exception {
  const AppException(this.message, {this.statusCode, this.cause});

  final String message;
  final int? statusCode;
  final Object? cause;

  @override
  String toString() =>
      '$runtimeType(message: $message, statusCode: $statusCode)';
}

/// Thrown when there is a connectivity or transport-level problem.
final class NetworkException extends AppException {
  const NetworkException([
    super.message = 'No internet connection or network timeout.',
    Object? cause,
  ]) : super(cause: cause);
}

/// Thrown when the remote server returns an error response.
final class ServerException extends AppException {
  const ServerException(
    super.message, {
    super.statusCode,
    super.cause,
  });
}

/// Thrown when authentication or authorization fails (e.g. HTTP 401/403).
final class AuthException extends AppException {
  const AuthException([
    super.message = 'Authentication failed.',
    int? statusCode,
    Object? cause,
  ]) : super(statusCode: statusCode, cause: cause);
}

/// Thrown when reading from or writing to local cache/storage fails.
final class CacheException extends AppException {
  const CacheException([
    super.message = 'Local storage error.',
    Object? cause,
  ]) : super(cause: cause);
}

/// Thrown for unhandled or unexpected infrastructure errors.
final class UnexpectedException extends AppException {
  const UnexpectedException([
    super.message = 'An unexpected error occurred.',
    Object? cause,
  ]) : super(cause: cause);
}
