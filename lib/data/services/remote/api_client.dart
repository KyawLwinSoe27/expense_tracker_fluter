import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;

  /// Accept Dio instance from DI instead of creating internally
  ApiClient({required Dio dio}) : _dio = dio {
    // Add LogInterceptor once (if not already added)
    bool hasLogInterceptor = _dio.interceptors.any((i) => i is LogInterceptor);
    if (!hasLogInterceptor) {
      _dio.interceptors.add(LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        logPrint: (obj) => log(obj.toString(), name: "API"),
      ));
    }
  }

  /// ------------------------------
  /// Basic Requests
  /// ------------------------------

  Future<Response<T>> get<T>(
      String endpoint, {
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      return await _dio.get<T>(
        endpoint,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  Future<Response<T>> post<T>(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      return await _dio.post<T>(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  Future<Response<T>> put<T>(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      return await _dio.put<T>(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  Future<Response<T>> delete<T>(
      String endpoint, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      return await _dio.delete<T>(
        endpoint,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  /// ------------------------------
  /// Upload / Download etc. (same as your code)
  /// ------------------------------

  void _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        log("Connection timeout", name: "API");
        break;
      case DioExceptionType.sendTimeout:
        log("Send timeout", name: "API");
        break;
      case DioExceptionType.receiveTimeout:
        log("Receive timeout", name: "API");
        break;
      case DioExceptionType.badResponse:
        log("Bad response: ${error.response?.statusCode}", name: "API");
        break;
      case DioExceptionType.cancel:
        log("Request cancelled", name: "API");
        break;
      case DioExceptionType.unknown:
        log("Unknown error: ${error.message}", name: "API");
        break;
      default:
        log("Unhandled Dio error: ${error.message}", name: "API");
    }
  }
}
