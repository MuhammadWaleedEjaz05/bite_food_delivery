import 'package:bite_food_delivery/app/constants/fa_keys.dart';
import 'package:dio/dio.dart';

final Dio dioOptions = Dio(
  BaseOptions(
    baseUrl: FaKeys.baseUrl,
    headers: {'Content-Type': 'application/json'},
    responseType: ResponseType.json,
    connectTimeout: const Duration(seconds: 60),
    sendTimeout: const Duration(seconds: 60),
    receiveTimeout: const Duration(seconds: 60),
    transformTimeout: const Duration(seconds: 60),
  ),
);
