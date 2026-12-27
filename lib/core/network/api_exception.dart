import 'package:dio/dio.dart';
import 'package:news_app/core/config/constants/app_strings.dart';

class ApiException implements Exception {
  final String? code;
  final String message;

  const ApiException({this.code, required this.message});

  factory ApiException.fromDioException(DioException e) {
    final data = e.response?.data;
    if (data is Map<String, dynamic> && data['message'] is String) {
      return ApiException(
        code: data['code'] as String?,
        message: data['message'] as String,
      );
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ApiException(
          code: 'timeout',
          message: AppStrings.connectionTimeout,
        );
      case DioExceptionType.connectionError:
        return const ApiException(
          code: 'noInternet',
          message: AppStrings.noInternetConnection,
        );
      case DioExceptionType.cancel:
        return const ApiException(
          code: 'cancelled',
          message: AppStrings.requestCancelled,
        );
      default:
        return ApiException(
          code: 'http_${e.response?.statusCode ?? 'unknown'}',
          message: e.message ?? AppStrings.defaultError,
        );
    }
  }

  @override
  String toString() => code != null ? '[$code] $message' : message;
}
