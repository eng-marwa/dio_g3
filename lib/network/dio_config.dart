import 'package:dio/dio.dart';
import 'package:dio_g3/network/api_constants.dart';

class DioConfig {
  DioConfig._();

  static final Duration timeOut = const Duration(seconds: 30);

  static Dio getDio() {
    Dio dio = Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.connectTimeout = timeOut
      ..options.receiveTimeout = timeOut
      ..options.headers = {
        'Content-Type': 'application/json; charset=UTF-8',
        'Accept': 'application/json',
      }
      ..interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    return dio;
  }
}

// class AuthInterceptor extends InterceptorsWrapper {
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
//     //add token or other auth logic here if needed
//     /*options.headers = {
//     'Authorization':'Bearer $token'
//     }
//      */
//     super.onRequest(options, handler);
//     //handle request globally if needed
//     // handler.next(options);
//   }
//
//   @override
//   void onResponse(Response response, ResponseInterceptorHandler handler) {
//     //handle response globally if needed
//     super.onResponse(response, handler);
//     print('Response: ${response.statusCode} ${response.data}');
//     // handler.resolve(response);
//   }
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) {
//     super.onError(err, handler);
//     if(err !=null) {
//       print('Error: ${err.message}');
//       handler.next(err);
//     }
//   }
// }
