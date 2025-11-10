import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('\n🚀 REQUEST');
      print('📍 URL: ${options.baseUrl}${options.path}');
      print('🔧 Method: ${options.method}');
      print('📊 Headers: ${options.headers}');
      if (options.data != null) {
        print('📦 Data: ${options.data}');
      }
      if (options.queryParameters.isNotEmpty) {
        print('🔍 Query Parameters: ${options.queryParameters}');
      }
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print('\n RESPONSE');
      print(' URL: ${response.requestOptions.baseUrl}${response.requestOptions.path}');
      print(' Status Code: ${response.statusCode}');
      print(' Data: ${response.data}');
      final startTime = response.requestOptions.extra['start_time'] as int?;
      if (startTime != null) {
        final duration = DateTime.now().millisecondsSinceEpoch - startTime;
        print('⏱️ Duration: ${duration}ms');
      }
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('\n ERROR');
      print(' URL: ${err.requestOptions.baseUrl}${err.requestOptions.path}');
      print(' Method: ${err.requestOptions.method}');
      print(' Status Code: ${err.response?.statusCode}');
      print(' Error: ${err.message}');
      if (err.response?.data != null) {
        print(' Response Data: ${err.response?.data}');
      }
    }
    handler.next(err);
  }
}
