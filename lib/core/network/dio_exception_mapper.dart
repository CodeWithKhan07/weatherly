import 'package:dio/dio.dart';
import 'package:weatherly/core/exceptions/app_exceptions.dart';

/// Shared mapping from [DioException] to [AppException].
///
/// [badResponseMessage] – optional message for [ServerException].
/// [fallback] – exception returned for unclassified errors (defaults to
/// [UnknownNetworkException]).
AppException mapDioException(
  DioException e, {
  String? badResponseMessage,
  AppException fallback = const UnknownNetworkException(),
}) {
  return switch (e.type) {
    DioExceptionType.connectionError => const NoInternetException(),
    DioExceptionType.connectionTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.sendTimeout => const TimeoutException(),
    DioExceptionType.badResponse => ServerException(
      statusCode: e.response?.statusCode,
      message: badResponseMessage ?? "",
    ),
    _ => fallback,
  };
}
