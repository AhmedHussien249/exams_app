import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthInterceptor extends Interceptor {
  final AppPreferences _appPreferences;

  AuthInterceptor(this._appPreferences);

  final _publicPaths = [
    ApiConstants.login,
    ApiConstants.signup,
    ApiConstants.changePassword,
    ApiConstants.forgetPassword,
    ApiConstants.verifyResetCode,
    ApiConstants.resetPassword,
  ];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    bool isPublicPath = _publicPaths.any((path) => options.path.endsWith(path));

    if (isPublicPath) {
      log("AuthInterceptor: Public path [${options.path}], skipping token.");
      return handler.next(options);
    }

    log("AuthInterceptor: Private path [${options.path}], adding token.");
    final token = _appPreferences.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers["token"] = token;
    }

    return handler.next(options);
  }
}
