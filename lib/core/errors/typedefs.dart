import 'package:fpdart/fpdart.dart';

import 'failures.dart';

/// Standard asynchronous return type for domain repositories and use cases.
typedef ResultFuture<T> = Future<Either<Failure, T>>;

/// Standard asynchronous return type for operations with no return value.
typedef ResultVoid = Future<Either<Failure, void>>;

/// Convenience alias for JSON-like maps.
typedef DataMap = Map<String, dynamic>;
