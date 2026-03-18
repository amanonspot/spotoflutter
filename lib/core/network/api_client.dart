import 'dart:async';

import 'package:dio/dio.dart';

import '../../utils/config.dart';
import '../security/secure_token_store.dart';

class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.isNetworkError = false,
  });

  final String message;
  final int? statusCode;
  final bool isNetworkError;

  @override
  String toString() => message;
}

class ApiClient {
  ApiClient({
    Dio? dio,
    SecureTokenStore? tokenStore,
  })  : _tokenStore = tokenStore ?? SecureTokenStore(),
        _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: _validatedBaseUrl(),
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
                sendTimeout: const Duration(seconds: 10),
                headers: const <String, String>{
                  'Content-Type': 'application/json',
                },
              ),
            ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (!_isSecurePath(options.path)) {
            handler.reject(
              DioException(
                requestOptions: options,
                error: 'Blocked non-HTTPS request path.',
                type: DioExceptionType.badCertificate,
              ),
            );
            return;
          }

          final authRequired = options.extra['authRequired'] != false;
          if (authRequired) {
            final token = await _tokenStore.readToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          }
          handler.next(options);
        },
      ),
    );
  }

  final Dio _dio;
  final SecureTokenStore _tokenStore;

  Future<Map<String, dynamic>> post(
    String path, {
    required Map<String, dynamic> data,
    bool authRequired = true,
    int retryCount = 1,
  }) {
    return _requestWithRetry(
      () => _dio.post<dynamic>(
        path,
        data: data,
        options: Options(extra: <String, dynamic>{'authRequired': authRequired}),
      ),
      retryCount,
    );
  }

  Future<Map<String, dynamic>> _requestWithRetry(
    Future<Response<dynamic>> Function() request,
    int retryCount,
  ) async {
    var attempt = 0;
    while (true) {
      try {
        final response = await request();
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return data;
        }
        throw const ApiException(message: 'Unexpected response format.');
      } on DioException catch (error) {
        final shouldRetry = _isRetryable(error) && attempt < retryCount;
        if (shouldRetry) {
          attempt += 1;
          await Future<void>.delayed(Duration(milliseconds: 250 * attempt));
          continue;
        }
        throw _toApiException(error);
      }
    }
  }

  bool _isRetryable(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.connectionError) {
      return true;
    }
    final statusCode = error.response?.statusCode ?? 0;
    return statusCode >= 500;
  }

  ApiException _toApiException(DioException error) {
    final statusCode = error.response?.statusCode;
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.connectionError) {
      return const ApiException(
        message: 'Network unavailable. Please try again.',
        isNetworkError: true,
      );
    }

    if (statusCode == 401) {
      return const ApiException(message: 'Session expired. Please log in again.');
    }

    if (statusCode != null && statusCode >= 400 && statusCode < 500) {
      return const ApiException(message: 'Request failed. Please verify details.');
    }

    return const ApiException(
      message: 'Service unavailable. Please try again in a moment.',
    );
  }

  static String _validatedBaseUrl() {
    final uri = Uri.tryParse(Config.baseUrl);
    if (uri == null || uri.scheme.toLowerCase() != 'https') {
      return 'https://example.com/';
    }
    final normalized = uri.toString();
    return normalized.endsWith('/') ? normalized : '$normalized/';
  }

  bool _isSecurePath(String path) {
    final uri = Uri.tryParse(path);
    if (uri == null || !uri.hasScheme) {
      return true;
    }
    return uri.scheme.toLowerCase() == 'https';
  }
}
