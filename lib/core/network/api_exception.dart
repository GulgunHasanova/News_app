import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  factory ApiException.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.cancel:
        return ApiException("Request to API server was cancelled");
      case DioExceptionType.connectionTimeout:
        return ApiException("Connection timeout with API server");
      case DioExceptionType.receiveTimeout:
        return ApiException("Receive timeout in connection with API server");
      case DioExceptionType.sendTimeout:
        return ApiException("Send timeout in connection with API server");
      case DioExceptionType.badResponse:
        return ApiException(
            _handleError(dioException.response?.statusCode, dioException.response?.data),
            dioException.response?.statusCode);
      case DioExceptionType.badCertificate:
        return ApiException("Bad certificate");
      case DioExceptionType.connectionError:
        return ApiException("No Internet Connection");
      case DioExceptionType.unknown:
        return ApiException("Something went wrong");
    }
  }

  static String _handleError(int? statusCode, dynamic error) {
    switch (statusCode) {
      case 400:
        return error['message'] ?? 'Bad request';
      case 401:
        return error['message'] ?? 'Unauthorized';
      case 403:
        return error['message'] ?? 'Forbidden';
      case 404:
        return error['message'] ?? 'Not found';
      case 429:
        return error['message'] ?? 'Too many requests';
      case 500:
        return error['message'] ?? 'Internal server error';
      default:
        return 'Oops something went wrong';
    }
  }

  @override
  String toString() => message;
}
