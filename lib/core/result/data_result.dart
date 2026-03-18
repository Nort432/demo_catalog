import 'dart:developer';

import 'package:dio/dio.dart';

class DataResult<T> {
  const DataResult._({
    this.data,
    this.errorMessage,
  });

  factory DataResult.success(T data) {
    return DataResult<T>._(data: data);
  }

  factory DataResult.failure(Object error, StackTrace stackTrace) {
    _logError(error, stackTrace);
    return DataResult<T>._(errorMessage: _mapErrorMessage(error));
  }

  final T? data;
  final String? errorMessage;

  bool get isSuccess => errorMessage == null;
  bool get isFailure => errorMessage != null;

  static String _mapErrorMessage(Object error) {
    if (error is DioException) {
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.badCertificate) {
        return 'Network error. Check your internet connection.';
      }

      if (error.type == DioExceptionType.badResponse) {
        final statusCode = error.response?.statusCode;
        if (statusCode == 404) {
          return 'Requested resource was not found (404).';
        }
        if (statusCode != null && statusCode >= 500) {
          return 'Server error. Please try again later.';
        }
        return 'Unexpected error. Please try again.';
      }
    }

    if (error is FormatException) {
      return 'Could not parse catalog data.';
    }

    return 'Unexpected error. Please try again.';
  }

  static void _logError(Object error, StackTrace stackTrace) {
    log(
      'Data operation failed.',
      name: 'DataResult',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
