import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Lightweight application logger backed by `dart:developer`.
abstract final class AppLogger {
  static void debug(String message, {String name = 'APP'}) {
    if (kDebugMode) {
      developer.log(message, name: name);
    }
  }

  static void info(String message, {String name = 'APP'}) {
    if (kDebugMode) {
      developer.log(message, name: name, level: 800);
    }
  }

  static void warning(
    String message, {
    String name = 'APP',
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (kDebugMode) {
      developer.log(
        message,
        name: name,
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  static void error(
    String message, {
    String name = 'APP',
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: name,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
