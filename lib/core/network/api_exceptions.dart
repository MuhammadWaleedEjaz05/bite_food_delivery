import 'package:dio/dio.dart';

class NetworkException implements Exception {
  String? message;

  NetworkException(String? message) {
    this.message = message ?? 'Something went wrong';
  }

  factory NetworkException.dioException(DioException dio) {
    final String message = switch (dio.type) {
      DioExceptionType.connectionTimeout => 'Connection timed out',
      DioExceptionType.sendTimeout => 'Send timed out',
      DioExceptionType.receiveTimeout => 'Receive timed out',
      DioExceptionType.transformTimeout => 'Transform timed out',
      DioExceptionType.connectionError => 'Connection failed',
      DioExceptionType.cancel => 'Request cancelled',
      DioExceptionType.badCertificate => 'Bad certificate',
      DioExceptionType.unknown => 'Something went wrong',
      DioExceptionType.badResponse => _handleResponse(dio),
    };

    return NetworkException(message);
  }

  static String _handleResponse(DioException dio) {
    switch (dio.response?.statusCode) {
      case 200:
      case 201:
      case 400:
        return _handleBadResponse(dio);
      case 401:
        return 'Unauthenticated';
      default:
        return 'Something went wrong';
    }
  }

  static String _handleBadResponse(DioException dio) {
    final data = dio.response?.data;
    if (data is Map) {
      for (final key in const ['error', 'errors', 'message']) {
        if (data.containsKey(key)) {
          final error = data[key];
          if (error is Map && error.isNotEmpty) {
            return '${error.entries.first.value}';
          }
          if (error is List && error.isNotEmpty) {
            return '${error.first}';
          }
          if (error is String) {
            return error;
          }
          return '$error';
        }
      }
    }
    return 'Something went wrong';
  }
}
