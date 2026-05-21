import 'dart:io' show HttpStatus;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:retrofit/retrofit.dart';

import '../../utils/logger.dart';
import '../../utils/resources/data_state.dart';

abstract class BaseApiRepository {
  @protected
  Future<DataState<T>> getStateOf<T>({
    required Future<HttpResponse<T>> Function() request,
  }) async {
    try {
      final httpResponse = await request();
      if (httpResponse.response.statusCode == HttpStatus.ok ||
          httpResponse.response.statusCode == HttpStatus.created ||
          httpResponse.response.statusCode == HttpStatus.accepted ||
          httpResponse.response.statusCode == HttpStatus.noContent ||
          httpResponse.response.statusCode == HttpStatus.resetContent ||
          httpResponse.response.statusCode == HttpStatus.partialContent) {
        return DataSuccess(httpResponse.data);
      } else {
        throw DioException(
          response: httpResponse.response,
          requestOptions: httpResponse.response.requestOptions,
        );
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.connectionError) {
        AppLogger.error('Connection Error: ${error.message}');
        AppLogger.error('Error Type: ${error.type}');
        AppLogger.error('Request URL: ${error.requestOptions.uri}');
      }
      return DataFailed(error);
    } catch (error) {
      AppLogger.error('Unexpected error in API call', error);
      return DataFailed(
        DioException(requestOptions: RequestOptions(), error: error),
      );
    }
  }
}
