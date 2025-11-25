import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/core/interceptors/auth_interceptors.dart';
import 'package:injectable/injectable.dart';

@module
abstract class DioModule {
  @singleton
  Dio dio(AuthInterceptor authInterceptor) {
    final dio = Dio(BaseOptions(baseUrl: ApiConstants.apiBaseUrl));

    dio.interceptors.add(authInterceptor);

    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (o) => log(o.toString()),
      ),
    );

    return dio;
  }
}
