import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  DioClient._();

  static final Dio _weatherDio = _buildDio(
    baseUrl: 'https://api.open-meteo.com/v1/',
  );

  static final Dio _geocodingDio = _buildDio(
    baseUrl: 'https://geocoding-api.open-meteo.com/v1/',
  );

  static Dio get weather => _weatherDio;
  static Dio get geocoding => _geocodingDio;

  static Dio _buildDio({required String baseUrl}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Pretty logger — debug builds only
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: false,
          requestBody: false,
          responseHeader: false,
          responseBody: true,
          error: true,
          compact: true,
          maxWidth: 120,
          logPrint: (obj) => debugPrint(obj.toString()),
        ),
      );
    }

    // Error interceptor
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException e, ErrorInterceptorHandler handler) {
          final error = _mapException(e);
          handler.next(error);
        },
      ),
    );

    return dio;
  }

  static DioException _mapException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return e.copyWith(
          message: 'Connection timed out. Check your internet.',
        );
      case DioExceptionType.connectionError:
        return e.copyWith(message: 'No internet connection.');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        return e.copyWith(
          message: 'Server error ($statusCode). Try again later.',
        );
      default:
        return e.copyWith(message: 'Something went wrong. Try again.');
    }
  }
}
