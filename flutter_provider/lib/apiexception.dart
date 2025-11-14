import 'package:dio/dio.dart';

class ApiException implements Exception {
  final int? code;
  final String message;
  final dynamic data;

  ApiException({this.code, required this.message, this.data});

  @override
  String toString() {
    return 'ApiException(code: $code, message: $message, data: $data)';
  }
}

class ErrorHandler {
  static String getErrorMessage(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'Timeout';
        case DioExceptionType.badResponse:
          return _handleStatusCode(error.response?.statusCode);
        default:
          return 'Something went wrong';
      }
    }
    return 'Something went wrong';
  }

  static String _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad Request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not Found';
      case 500:
        return 'Internal Server Error';
      default:
        return 'Something went wrong';
    }
  }
}
