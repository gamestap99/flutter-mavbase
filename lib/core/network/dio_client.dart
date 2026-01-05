import 'package:dio/dio.dart';
import 'package:mavbase/core/constants/constants.dart';
import 'package:mavbase/core/utils/logger.dart';

/// Content type constants
class ContentTypes {
  ContentTypes._();

  static const String json = 'application/json';
  static const String formData = 'multipart/form-data';
  static const String formUrlEncoded = 'application/x-www-form-urlencoded';
}

/// Dio HTTP client singleton
class DioClient {
  DioClient._internal();

  static final DioClient _instance = DioClient._internal();
  static DioClient get instance => _instance;

  late final Dio _dio;

  Dio get dio => _dio;

  /// Initialize Dio with interceptors
  void init({String? baseUrl}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl ?? ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': ContentTypes.json,
          'Accept': ContentTypes.json,
        },
      ),
    );

    _dio.interceptors.addAll([
      _LogInterceptor(),
      _ErrorInterceptor(),
    ]);
  }

  /// Add auth token to headers
  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  /// Remove auth token
  void clearAuthToken() {
    _dio.options.headers.remove('Authorization');
  }

  // ============================================================
  // HTTP Methods with flexible Content-Type support
  // ============================================================

  /// GET request
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.get<T>(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// POST request with JSON body
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// POST request with FormData (for file uploads)
  Future<Response<T>> postFormData<T>(
    String path, {
    required FormData formData,
    Map<String, dynamic>? queryParameters,
    void Function(int, int)? onSendProgress,
  }) {
    return _dio.post<T>(
      path,
      data: formData,
      queryParameters: queryParameters,
      options: Options(
        contentType: ContentTypes.formData,
      ),
      onSendProgress: onSendProgress,
    );
  }

  /// POST request with URL-encoded form
  Future<Response<T>> postUrlEncoded<T>(
    String path, {
    required Map<String, dynamic> data,
    Map<String, dynamic>? queryParameters,
  }) {
    return _dio.post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: Options(
        contentType: ContentTypes.formUrlEncoded,
      ),
    );
  }

  /// PUT request
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// PUT request with FormData
  Future<Response<T>> putFormData<T>(
    String path, {
    required FormData formData,
    Map<String, dynamic>? queryParameters,
    void Function(int, int)? onSendProgress,
  }) {
    return _dio.put<T>(
      path,
      data: formData,
      queryParameters: queryParameters,
      options: Options(
        contentType: ContentTypes.formData,
      ),
      onSendProgress: onSendProgress,
    );
  }

  /// DELETE request
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// PATCH request
  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.patch<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  // ============================================================
  // Helper methods
  // ============================================================

  /// Create FormData from map with files
  /// 
  /// Example:
  /// ```dart
  /// final formData = DioClient.instance.createFormData(
  ///   fields: {'name': 'John', 'email': 'john@example.com'},
  ///   files: {'avatar': File('path/to/file.jpg')},
  /// );
  /// ```
  FormData createFormData({
    Map<String, dynamic>? fields,
    Map<String, MultipartFile>? files,
  }) {
    final formData = FormData();
    
    // Add regular fields
    fields?.forEach((key, value) {
      formData.fields.add(MapEntry(key, value.toString()));
    });
    
    // Add files
    files?.forEach((key, file) {
      formData.files.add(MapEntry(key, file));
    });
    
    return formData;
  }

  /// Create MultipartFile from file path
  Future<MultipartFile> createMultipartFile(
    String filePath, {
    String? filename,
  }) async {
    return MultipartFile.fromFile(
      filePath,
      filename: filename,
    );
  }
}

/// Log all requests and responses
class _LogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.info('REQUEST[${options.method}] => ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    AppLogger.info(
      'RESPONSE[${response.statusCode}] => ${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.apiError(
      err.requestOptions.uri.toString(),
      err.response?.statusCode,
      err.message,
    );
    handler.next(err);
  }
}

/// Handle errors globally
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Transform DioException to more readable format
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        handler.next(
          DioException(
            requestOptions: err.requestOptions,
            error: 'Connection timeout. Please try again.',
            type: err.type,
          ),
        );
        break;
      case DioExceptionType.connectionError:
        handler.next(
          DioException(
            requestOptions: err.requestOptions,
            error: 'No internet connection.',
            type: err.type,
          ),
        );
        break;
      default:
        handler.next(err);
    }
  }
}
