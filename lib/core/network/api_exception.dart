import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({required this.message, this.statusCode});

  @override
  String toString() {
    return '$message with error code: ${statusCode ?? 'unknown'}';
  }
}

ApiException fromDioException(DioException error){
  switch(error.type){
    case DioExceptionType.connectionTimeout:
      return ApiException(message: 'Connection timed out');
    case DioExceptionType.sendTimeout:
      return ApiException(message: 'Send timed out');
    case DioExceptionType.receiveTimeout:
      return ApiException(message: 'Receive timed out');
    case DioExceptionType.badResponse:
      return ApiException(message: '${error.response?.statusMessage}', statusCode: error.response?.statusCode);
    case DioExceptionType.cancel:
      return ApiException(message: 'Request cancelled');
    case DioExceptionType.unknown:
    default:
      return ApiException(message: 'An unknown error occurred', statusCode: error.response?.statusCode);
  }
}
