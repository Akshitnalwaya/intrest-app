import 'package:dio/dio.dart';

import '../../error/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppException exception;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        exception = NetworkException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: err.response?.statusCode,
        );
      case DioExceptionType.badResponse:
        exception = _handleBadResponse(err.response);
      case DioExceptionType.cancel:
        exception = const NetworkException(message: 'Request was cancelled');
      case DioExceptionType.connectionError:
        exception = const NetworkException(
          message: 'No internet connection. Please check your network.',
        );
      case DioExceptionType.badCertificate:
        exception = const NetworkException(
          message: 'Certificate verification failed',
        );
      case DioExceptionType.unknown:
        exception = NetworkException(
          message: err.message ?? 'An unexpected error occurred',
        );
    }

    handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        error: exception,
        response: err.response,
        type: err.type,
      ),
    );
  }

  AppException _handleBadResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode ?? 0;
    final data = response?.data;

    var message = 'An error occurred';
    if (data is Map<String, dynamic>) {
      message =
          data['message'] as String? ??
          data['error'] as String? ??
          data['msg'] as String? ??
          message;
    }

    switch (statusCode) {
      case 400:
        return ValidationException(message: message, statusCode: statusCode);
      case 401:
        return AuthenticationException(
          message: 'Unauthorized. Please login again.',
          statusCode: statusCode,
        );
      case 403:
        return AuthenticationException(
          message: 'Access forbidden',
          statusCode: statusCode,
        );
      case 404:
        return ServerException(
          message: 'Resource not found',
          statusCode: statusCode,
        );
      case 409:
        return ServerException(message: message, statusCode: statusCode);
      case 422:
        return ValidationException(message: message, statusCode: statusCode);
      case 429:
        return ServerException(
          message: 'Too many requests. Please try again later.',
          statusCode: statusCode,
        );
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerException(
          message: 'Server error. Please try again later.',
          statusCode: statusCode,
        );
      default:
        return ServerException(message: message, statusCode: statusCode);
    }
  }
}
