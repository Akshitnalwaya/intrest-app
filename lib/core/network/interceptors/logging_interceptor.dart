import 'package:dio/dio.dart';

import '../../utils/logger.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.info('┌─────── REQUEST ───────');
    AppLogger.info('│ ${options.method} ${options.uri}');
    AppLogger.info('│ Headers: ${options.headers}');
    if (options.data != null) {
      AppLogger.info('│ Body: ${options.data}');
    }
    if (options.queryParameters.isNotEmpty) {
      AppLogger.info('│ Query Parameters: ${options.queryParameters}');
    }
    AppLogger.info('└───────────────────────');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    AppLogger.info('┌─────── RESPONSE ───────');
    AppLogger.info('│ ${response.statusCode} ${response.requestOptions.uri}');
    AppLogger.info('│ Body: ${response.data}');
    AppLogger.info('└────────────────────────');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error('┌─────── ERROR ───────');
    AppLogger.error('│ ${err.requestOptions.method} ${err.requestOptions.uri}');
    AppLogger.error('│ Error: ${err.error}');
    AppLogger.error('│ Message: ${err.message}');
    if (err.response != null) {
      AppLogger.error('│ Status Code: ${err.response?.statusCode}');
      AppLogger.error('│ Response: ${err.response?.data}');
    }
    AppLogger.error('└─────────────────────');
    super.onError(err, handler);
  }
}
