import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/env_config.dart';
import '../error/app_failure.dart';
import '../types/result.dart';
import '../services/auth_service.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;
  DioClient._internal();

  late final Dio _dio;
  late final AuthService _authService;

  void initialize(AuthService authService) {
    _authService = authService;
    _dio = Dio(BaseOptions(
      baseUrl: EnvConfig.instance.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Add auth headers if enabled
          if (_authService.isAuthEnabled) {
            final token = _authService.getToken();
            if (token != null) {
              options.headers['Authorization'] = token;
            }
            
            final userId = _authService.getUserId();
            if (userId != null) {
              options.headers['x-user-id'] = userId;
            }
          }
          
          if (kDebugMode) {
            print('[HTTP] ${options.method} ${options.uri}');
            print('[HTTP] Headers: ${options.headers}');
            if (options.data != null) {
              print('[HTTP] Data: ${options.data}');
            }
          }
          
          handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            print('[HTTP] ${response.statusCode} ${response.requestOptions.uri}');
          }
          handler.next(response);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            print('[HTTP ERROR] ${error.requestOptions.uri}');
            print('[HTTP ERROR] ${error.message}');
          }
          handler.next(error);
        },
      ),
    );
    
    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: false,
        responseHeader: false,
      ));
    }
  }

  Dio get client => _dio;

  Future<Result<T>> request<T>(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? queryParameters,
    dynamic data,
    T Function(dynamic)? parser,
  }) async {
    try {
      final response = await _dio.request(
        path,
        options: Options(method: method),
        queryParameters: queryParameters,
        data: data,
      );

      final responseData = parser != null 
          ? parser(response.data)
          : response.data as T;
      
      return Result.success(responseData);
    } on DioException catch (e) {
      return Result.failure(_mapDioError(e));
    } catch (e) {
      return Result.failure(
        AppFailure.unknown(message: 'Unexpected error: $e'),
      );
    }
  }

  AppFailure _mapDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return AppFailure.timeout(
          message: 'Request timeout. Please check your connection.',
        );

      case DioExceptionType.connectionError:
        return AppFailure.network(
          message: 'No internet connection. Please check your network.',
        );

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        final message = _extractErrorMessage(error.response?.data) ??
            'Server error occurred';

        switch (statusCode) {
          case 400:
            return AppFailure.validation(
              message: message,
              errors: _extractValidationErrors(error.response?.data),
            );
          case 401:
            return AppFailure.unauthorized(message: message);
          case 403:
            return AppFailure.forbidden(message: message);
          case 404:
            return AppFailure.notFound(message: message);
          default:
            return AppFailure.server(
              message: message,
              statusCode: statusCode,
            );
        }

      case DioExceptionType.cancel:
        return AppFailure.unknown(message: 'Request was cancelled');

      default:
        return AppFailure.unknown(
          message: error.message ?? 'Unknown error occurred',
        );
    }
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] as String? ??
          data['error'] as String? ??
          data['detail'] as String?;
    }
    return null;
  }

  Map<String, List<String>>? _extractValidationErrors(dynamic data) {
    if (data is Map<String, dynamic> && data.containsKey('errors')) {
      final errors = data['errors'] as Map<String, dynamic>?;
      if (errors != null) {
        return errors.map((key, value) {
          final messages = value is List
              ? value.cast<String>()
              : [value.toString()];
          return MapEntry(key, messages);
        });
      }
    }
    return null;
  }
}