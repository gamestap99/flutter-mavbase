/// Base exception for data layer
abstract class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => message;
}

/// Server exception - thrown when API returns error
class ServerException extends AppException {
  const ServerException({
    required super.message,
    super.statusCode,
  });
}

/// Network exception - thrown when no internet
class NetworkException extends AppException {
  const NetworkException({
    super.message = 'No internet connection',
  });
}

/// Timeout exception - thrown when request timeout
class TimeoutException extends AppException {
  const TimeoutException({
    super.message = 'Connection timeout',
  });
}

/// Cache exception - thrown when local storage fails
class CacheException extends AppException {
  const CacheException({
    super.message = 'Cache error',
  });
}

/// Parse exception - thrown when JSON parsing fails
class ParseException extends AppException {
  const ParseException({
    super.message = 'Failed to parse data',
  });
}
