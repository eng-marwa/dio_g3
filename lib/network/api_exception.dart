import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String? message;
  final int? code;

  ApiException({this.message, this.code});

  @override
  String toString() {
    return '$message $code';
  }
}

 ApiException fromDioError(DioException e) {
  switch (e.type) {
    case DioExceptionType.receiveTimeout:
      return ApiException(
        message: 'Receive timeout in connection with API server',
        code: e.response?.statusCode,
      );
    case DioExceptionType.sendTimeout:
      return ApiException(
        message: 'Send timeout in connection with API server',
        code: e.response?.statusCode,
      );
    case DioExceptionType.connectionTimeout:
      return ApiException(
        message: 'Connection timeout in connection with API server',
        code: e.response?.statusCode,
      );
    case DioExceptionType.badResponse:
      return ApiException(
        message:
            e.response?.statusMessage ??
            'Received invalid status code: ${e.response?.statusCode}',
        code: e.response?.statusCode,
      );
    case DioExceptionType.unknown:
    default:
      return ApiException(message: e.response?.statusMessage, code: e.response?.statusCode);
  }
}
