import 'package:dio/dio.dart';

import '../constants/api_constants.dart';

/// Provides a pre-configured singleton [Dio] instance for the entire app.
///
/// Usage:
/// ```dart
/// final dio = DioClient.instance;
/// ```
class DioClient {
  DioClient._();

  static Dio? _dio;

  /// Returns the singleton [Dio] instance with base configuration applied.
  static Dio get instance {
    _dio ??= _createDio();
    return _dio!;
  }

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout:
            const Duration(milliseconds: ApiConstants.connectTimeoutMs),
        receiveTimeout:
            const Duration(milliseconds: ApiConstants.receiveTimeoutMs),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );

    return dio;
  }

  /// Resets the singleton instance – primarily useful for testing.
  static void reset() {
    _dio?.close();
    _dio = null;
  }
}
