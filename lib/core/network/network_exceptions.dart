import 'package:dio/dio.dart';

class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  const NetworkException(this.message, {this.statusCode});

  factory NetworkException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const NetworkException('Request timed out. Please try again.');

      case DioExceptionType.connectionError:
        return const NetworkException(
          'No internet connection. Please check your network.',
        );

      case DioExceptionType.cancel:
        return const NetworkException('Request was cancelled.');

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;

        return NetworkException(
          _handleStatusCode(statusCode),
          statusCode: statusCode,
        );

      case DioExceptionType.badCertificate:
        return const NetworkException('Secure connection failed.');

      case DioExceptionType.unknown:
        return const NetworkException(
          'Something went wrong. Please try again.',
        );
    }
  }

  static String _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Invalid request. Please try again.';

      case 401:
        return 'Authentication failed. Check your TMDB API key.';

      case 403:
        return 'Access forbidden.';

      case 404:
        return 'Requested resource was not found.';

      case 429:
        return 'Too many requests. Please try again later.';

      case 500:
      case 502:
      case 503:
      case 504:
        return 'TMDB server is currently unavailable.';

      default:
        return 'Unexpected server error (Status: ${statusCode ?? 'unknown'}).';
    }
  }

  @override
  String toString() => message;
}
