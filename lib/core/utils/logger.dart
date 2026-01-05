import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// App logger - uses Sentry in production, print in debug
class AppLogger {
  AppLogger._();

  /// Log info message
  static void info(String message) {
    if (kDebugMode) {
      debugPrint('[INFO] $message');
    }
  }

  /// Log warning message
  static void warning(String message) {
    if (kDebugMode) {
      debugPrint('[WARNING] $message');
    } else {
      Sentry.captureMessage(message, level: SentryLevel.warning);
    }
  }

  /// Log error with optional stack trace
  static void error(
    String message, {
    dynamic error,
    StackTrace? stackTrace,
  }) {
    if (kDebugMode) {
      debugPrint('[ERROR] $message');
      if (error != null) debugPrint('Error: $error');
      if (stackTrace != null) debugPrint('StackTrace: $stackTrace');
    } else {
      Sentry.captureException(
        error ?? Exception(message),
        stackTrace: stackTrace,
      );
    }
  }

  /// Log API error
  static void apiError(
    String endpoint,
    int? statusCode,
    String? message,
  ) {
    error(
      'API Error: $endpoint',
      error: 'Status: $statusCode, Message: $message',
    );
  }
}
