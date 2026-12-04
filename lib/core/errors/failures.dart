/// Domain-level failure hierarchy.
///
/// Failures represent business-meaningful errors returned by repositories and
/// use cases via `Either<Failure, T>`. They intentionally have no dependency on
/// Flutter, Dio, or any infrastructure package.
sealed class Failure {
  const Failure(this.message, {this.code});

  final String message;
  final String? code;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure &&
          runtimeType == other.runtimeType &&
          message == other.message &&
          code == other.code;

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @override
  String toString() => '$runtimeType(message: $message, code: $code)';
}

final class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'Please check your internet connection and try again.',
    String? code,
  ]) : super(code: code);
}

final class ServerFailure extends Failure {
  const ServerFailure(
    super.message, {
    this.statusCode,
    super.code,
  });

  final int? statusCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      super == other && other is ServerFailure && statusCode == other.statusCode;

  @override
  int get hashCode => Object.hash(super.hashCode, statusCode);
}

final class AuthFailure extends Failure {
  const AuthFailure([
    super.message = 'Your session has expired. Please sign in again.',
    String? code,
  ]) : super(code: code);
}

final class CacheFailure extends Failure {
  const CacheFailure([
    super.message = 'Unable to load cached data.',
    String? code,
  ]) : super(code: code);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(
    super.message, {
    this.fieldErrors = const {},
    super.code,
  });

  final Map<String, String> fieldErrors;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (super != other || other is! ValidationFailure) return false;
    if (fieldErrors.length != other.fieldErrors.length) return false;
    for (final entry in fieldErrors.entries) {
      if (other.fieldErrors[entry.key] != entry.value) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(
        super.hashCode,
        Object.hashAll(
          fieldErrors.entries.map((e) => Object.hash(e.key, e.value)),
        ),
      );
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure([
    super.message = 'Something went wrong. Please try again.',
    String? code,
  ]) : super(code: code);
}
