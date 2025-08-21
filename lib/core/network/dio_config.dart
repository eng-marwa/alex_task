import 'package:alex_task/core/network/api_constants.dart';
import 'package:dio/dio.dart';

class DioConfig {
  DioConfig._();

  static Duration timeout = const Duration(seconds: 30);

  static Dio getDio() {
    Dio dio = Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.contentType = Headers.jsonContentType
      ..options.connectTimeout = timeout
      ..options.receiveTimeout = timeout
      ..options.headers = {'Content-Type': 'application/json'}
      ..interceptors.addAll([LogInterceptor(responseBody: true)]);
    return dio;
  }
}
