import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/core/utils/show_dialog.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthInterceptor extends Interceptor {
  final AppPreferences _appPreferences;
  final GlobalKey<NavigatorState> _navigatorKey;

  static bool _isSessionExpiredDialogShown = false;

  AuthInterceptor(this._appPreferences, this._navigatorKey);

  final _publicPaths = [
    ApiConstants.login,
    ApiConstants.signup,
    ApiConstants.forgetPassword,
    ApiConstants.verifyResetCode,
    ApiConstants.resetPassword,
  ];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    bool isPublicPath = _publicPaths.any((path) => options.path.endsWith(path));

    if (isPublicPath) {
      return handler.next(options);
    }

    final token = _appPreferences.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers["token"] = token;
    }

    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      bool isPublicPath = _publicPaths.any(
        (path) => err.requestOptions.path.endsWith(path),
      );

      if (!isPublicPath) {
        log("AuthInterceptor: 401 Unauthorized detected on protected path.");

        if (!_isSessionExpiredDialogShown) {
          _isSessionExpiredDialogShown = true;

          final context =
              _navigatorKey.currentState?.overlay?.context ??
              _navigatorKey.currentState?.context;

          if (context != null && context.mounted) {
            await showSessionExpiredDialog(
              context: context,
              onLoginPressed: () async {
                await _appPreferences.clearAll();
                _isSessionExpiredDialogShown = false;
                if (context.mounted) {
                  GoRouter.of(context).go(Routes.loginPath);
                }
              },
            );
          }
        }
      }
    }

    return handler.next(err);
  }
}
