import 'package:dio/dio.dart';

abstract class ApiResponseHelper {
  ApiResponseHelper._();

  static Response<Map<String, dynamic>> success({
    required String message,
    Map<String, dynamic>? data,
  }) {
    return Response<Map<String, dynamic>>(
      requestOptions: RequestOptions(),
      statusCode: 200,
      statusMessage: 'Success',
      data: {
        'success': true,
        'code': 200,
        'message': message,
        'data': ?data,
      },
    );
  }

  static Response<Map<String, dynamic>> error({
    required String error,
    int statusCode = 400,
  }) {
    return Response<Map<String, dynamic>>(
      requestOptions: RequestOptions(),
      statusCode: statusCode,
      statusMessage: 'Failed',
      data: {'success': false, 'code': statusCode, 'error': error},
    );
  }
}
