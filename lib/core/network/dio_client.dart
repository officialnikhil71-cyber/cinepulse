import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'api_constants.dart';
import 'network_exceptions.dart';

class DioClient {
  late final Dio _dio;

  DioClient() {
    final apiKey = dotenv.env['TMDB_API_KEY'];

    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('TMDB_API_KEY is missing in .env file');
    }

    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        responseType: ResponseType.json,
      ),
    );

    // Automatically attach TMDB API Key & default language
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters.putIfAbsent('api_key', () => apiKey);

          options.queryParameters.putIfAbsent('language', () => 'en-US');

          return handler.next(options);
        },
      ),
    );

    // Log requests/responses only in debug mode
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: false,
          responseBody: false,
          requestHeader: false,
          error: true,
        ),
      );
    }
  }

  /// Clean GET wrapper used by all repositories
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);

      return response;
    } on DioException catch (e) {
      throw NetworkException.fromDioException(e);
    }
  }
}
