import 'dart:developer';

import 'package:dio/dio.dart';

class DioFactory {
  static Dio createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://exam.elevateegy.com/api/v1/',
        connectTimeout: Duration(seconds: 30),
        receiveTimeout: Duration(seconds: 30),
        validateStatus: (status) {
          // اقبل كل الـ status codes أقل من 500
          // كده مش هيرمي exception على 404
          return status != null && status < 500;
        },
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // أضف Logging Interceptor
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
        logPrint: (object) {
          log('🌐 Dio Log: $object');
        },
      ),
    );

    return dio;
  }
}