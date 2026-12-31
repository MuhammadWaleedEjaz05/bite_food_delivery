import 'dart:developer';

import 'package:bite_food_delivery/app/constants/fa_keys.dart';
import 'package:bite_food_delivery/core/helpers/custom_feedback_helper.dart';
import 'package:bite_food_delivery/core/network/api_exceptions.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class NetworkHelper {
  final Dio _dio;
  final StorageHelper? _storageHelper;

  NetworkHelper(Dio? dio, this._storageHelper)
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: FaKeys.baseUrl,
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 30),
              sendTimeout: const Duration(seconds: 30),
              headers: {'Content-Type': 'application/json'},
            ),
          ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: _onRequest,
        onResponse: _onResponse,
        onError: _onError,
      ),
    );
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final accessToken = await _storageHelper?.getAccessToken();
      final refreshToken = await _storageHelper?.getRefreshToken();

      options.headers.addAll({
        if (accessToken != null && accessToken.isNotEmpty)
          'x-access-token': accessToken,
        if (refreshToken != null && refreshToken.isNotEmpty)
          'x-refresh-token': refreshToken,
      });

      if (kDebugMode) {
        log('''
========== REQUEST ==========
URL: ${options.uri}
METHOD: ${options.method}
QUERY: ${options.queryParameters}
BODY: ${options.data}
=============================
''');
      }

      handler.next(options);
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: e,
          type: DioExceptionType.unknown,
        ),
      );
    }
  }

  Future<void> _onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) async {
    try {
      final newAccessToken = response.headers.value('x-access-token');
      final newRefreshToken = response.headers.value('x-refresh-token');

      if (newAccessToken != null && newAccessToken.isNotEmpty) {
        await _storageHelper?.setAccessToken(newAccessToken);
      }

      if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
        await _storageHelper?.setRefreshToken(newRefreshToken);
      }

      if (kDebugMode) {
        log('''
========== RESPONSE ==========
URL: ${response.realUri}
STATUS: ${response.statusCode}
DATA: ${response.data}
==============================
''');
      }

      handler.next(response);
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: e,
          type: DioExceptionType.unknown,
        ),
      );
    }
  }

  void _onError(DioException error, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      log('''
========== ERROR ==========
URL: ${error.requestOptions.uri}
TYPE: ${error.type}
STATUS: ${error.response?.statusCode}
MESSAGE: ${error.message}
DATA: ${error.response?.data}
===========================
''');
    }

    handler.next(error);
  }

  void _handleError(DioException error, {required bool showError}) {
    final exception = NetworkException.dioException(error);

    if (showError) {
      CustomFeedbackHelper.showSnackBar(
        message: exception.message ?? '',
        type: FeedBackType.fail,
      );
    }
  }

  Future<Response<dynamic>?> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelTokens,
    void Function(int count, int total)? onReceiveProgress,
    bool showError = true,
  }) async {
    try {
      return await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelTokens,
        onReceiveProgress: onReceiveProgress,
      );
    } on DioException catch (e) {
      _handleError(e, showError: showError);
      return null;
    }
  }

  Future<Response<dynamic>?> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelTokens,
    void Function(int count, int total)? onSendProgress,
    void Function(int count, int total)? onReceiveProgress,
    bool showError = true,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelTokens,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } on DioException catch (e) {
      _handleError(e, showError: showError);
      return null;
    }
  }

  Future<Response<dynamic>?> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelTokens,
    void Function(int count, int total)? onSendProgress,
    void Function(int count, int total)? onReceiveProgress,
    bool showError = true,
  }) async {
    try {
      return await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelTokens,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
    } on DioException catch (e) {
      _handleError(e, showError: showError);
      return null;
    }
  }

  Future<Response<dynamic>?> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelTokens,
    bool showError = true,
  }) async {
    try {
      return await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelTokens,
      );
    } on DioException catch (e) {
      _handleError(e, showError: showError);
      return null;
    }
  }

  Future<Response<dynamic>?> download(
    String path, {
    required String savePath,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelTokens,
    void Function(int count, int total)? onReceiveProgress,
    bool showError = true,
    bool deleteOnError = true,
  }) async {
    try {
      return await _dio.download(
        path,
        savePath,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelTokens,
        onReceiveProgress: onReceiveProgress,
        deleteOnError: deleteOnError,
      );
    } on DioException catch (e) {
      _handleError(e, showError: showError);
      return null;
    }
  }

  void cancelRequests({required CancelToken cancelToken, String? reason}) {
    if (!cancelToken.isCancelled) {
      cancelToken.cancel(reason);
    }
  }

  Dio get dio => _dio;
}
