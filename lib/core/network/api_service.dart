import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:mavbase/core/error/exceptions.dart';
import 'package:mavbase/core/error/failure.dart';
import 'package:mavbase/core/network/dio_client.dart';
import 'package:mavbase/core/network/network_info.dart';
import 'package:mavbase/core/utils/logger.dart';

/// API Service wrapper that returns `Either<Failure, T>`
/// Handles all error conversion automatically
class ApiService {
  final DioClient _dioClient;
  final NetworkInfo _networkInfo;

  ApiService({
    required DioClient dioClient,
    required NetworkInfo networkInfo,
  })  : _dioClient = dioClient,
        _networkInfo = networkInfo;

  /// Execute API call with automatic error handling
  /// Returns `Either<Failure, T>` instead of throwing exceptions
  Future<Either<Failure, T>> execute<T>({
    required Future<Response<dynamic>> Function() request,
    required T Function(dynamic data) parser,
  }) async {
    // Check network connectivity
    if (!await _networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final response = await request();
      final parsed = parser(response.data);
      return Right(parsed);
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } on ParseException catch (e) {
      return Left(ParseFailure(message: e.message));
    } catch (e, stackTrace) {
      AppLogger.error('Unexpected error', error: e, stackTrace: stackTrace);
      return Left(UnknownFailure(message: e.toString()));
    }
  }

  /// GET request with Either response
  Future<Either<Failure, T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) {
    return execute(
      request: () => _dioClient.get(path, queryParameters: queryParameters),
      parser: parser,
    );
  }

  /// POST request with Either response
  Future<Either<Failure, T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) {
    return execute(
      request: () => _dioClient.post(path, data: data, queryParameters: queryParameters),
      parser: parser,
    );
  }

  /// POST FormData with Either response
  Future<Either<Failure, T>> postFormData<T>(
    String path, {
    required FormData formData,
    Map<String, dynamic>? queryParameters,
    void Function(int, int)? onSendProgress,
    required T Function(dynamic data) parser,
  }) {
    return execute(
      request: () => _dioClient.postFormData(
        path,
        formData: formData,
        queryParameters: queryParameters,
        onSendProgress: onSendProgress,
      ),
      parser: parser,
    );
  }

  /// PUT request with Either response
  Future<Either<Failure, T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) {
    return execute(
      request: () => _dioClient.put(path, data: data, queryParameters: queryParameters),
      parser: parser,
    );
  }

  /// DELETE request with Either response
  Future<Either<Failure, T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    required T Function(dynamic data) parser,
  }) {
    return execute(
      request: () => _dioClient.delete(path, data: data, queryParameters: queryParameters),
      parser: parser,
    );
  }

  /// Convert DioException to Failure
  Failure _handleDioError(DioException error) {
    AppLogger.apiError(
      error.requestOptions.uri.toString(),
      error.response?.statusCode,
      error.message,
    );

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutFailure();

      case DioExceptionType.connectionError:
        return const NetworkFailure();

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 500;
        final message = _extractErrorMessage(error.response?.data);
        return ServerFailure.fromStatusCode(statusCode, message);

      case DioExceptionType.cancel:
        return const UnknownFailure(message: 'Request cancelled');

      default:
        return UnknownFailure(message: error.message ?? 'Unknown error');
    }
  }

  /// Extract error message from response data
  String? _extractErrorMessage(dynamic data) {
    if (data == null) return null;
    if (data is String) return data;
    if (data is Map) {
      return data['message'] as String? ??
          data['error'] as String? ??
          data['msg'] as String?;
    }
    return null;
  }
}
