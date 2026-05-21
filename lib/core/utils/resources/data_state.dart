import 'package:dio/dio.dart';

import '../../error/exceptions.dart';

abstract class DataState<T> {
  const DataState({this.data, this.error});
  final T? data;
  final DioException? error;
}

class DataSuccess<T> extends DataState<T> {
  const DataSuccess(T data) : super(data: data);
}

class DataFailed<T> extends DataState<T> {
  DataFailed(DioException error) : super(data: null, error: error);

  String get errorMessage {
    final innerError = error?.error;
    if (innerError is AppException && innerError.message.isNotEmpty) {
      return innerError.message;
    }
    if (error?.response?.data is Map<String, dynamic>) {
      final responseData = error!.response!.data as Map<String, dynamic>;
      if (responseData.containsKey('message')) {
        return responseData['message'] as String;
      }
    }
    if (error?.message != null && error!.message!.isNotEmpty) {
      return error!.message!;
    }
    return switch (error?.type) {
      DioExceptionType.connectionError =>
        'No internet connection. Please check your network.',
      DioExceptionType.connectionTimeout ||
      DioExceptionType.receiveTimeout ||
      DioExceptionType.sendTimeout =>
        'Request timed out. Please try again.',
      DioExceptionType.badResponse =>
        'Server error (${error?.response?.statusCode}). Please try again.',
      DioExceptionType.unknown => 'Something went wrong. Please try again.',
      _ => 'Something went wrong. Please try again.',
    };
  }
}

class DataNotSet<T> extends DataState<T> {
  const DataNotSet();
}
