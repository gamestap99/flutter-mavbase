import 'package:equatable/equatable.dart';

/// Base Failure class for all failures
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({
    required this.message,
    this.statusCode,
  });

  @override
  List<Object?> get props => [message, statusCode];
}

/// Server failure - API returned error
class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.statusCode,
  });

  factory ServerFailure.fromStatusCode(int statusCode, [String? message]) {
    final defaultMessage = switch (statusCode) {
      400 => 'Bad request',
      401 => 'Unauthorized',
      403 => 'Forbidden',
      404 => 'Not found',
      500 => 'Internal server error',
      502 => 'Bad gateway',
      503 => 'Service unavailable',
      _ => 'Server error',
    };

    return ServerFailure(
      message: message ?? defaultMessage,
      statusCode: statusCode,
    );
  }
}

/// Network failure - No internet connection
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection. Please check your network.',
  });
}

/// Timeout failure - Request timeout
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.message = 'Connection timeout. Please try again.',
  });
}

/// Cache failure - Local storage error
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Failed to load cached data.',
  });
}

/// Unknown failure - Unexpected error
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred.',
  });
}

/// Parse failure - JSON parsing error
class ParseFailure extends Failure {
  const ParseFailure({
    super.message = 'Failed to parse response data.',
  });
}
