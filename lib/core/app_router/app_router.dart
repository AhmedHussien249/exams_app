// lib/core/routing/app_router.dart

import 'package:exams_app/features/login/presentation/views/screens/login_screen.dart';
import 'package:go_router/go_router.dart';




class Routes {
  static const String loginPath = '/login';
  static const String signupPath = '/signup';
  static const String forgetPasswordPath = '/forget-password';

  static const String loginName = 'login';
  static const String signupName = 'signup';
  static const String forgetPasswordName = 'forgetPassword';
  static const String homePath = '/home';
  static const String homeName = 'home';

}


class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.loginPath,
    routes: [
      GoRoute(
        path: Routes.loginPath,              // '/login'
        name: Routes.loginName,              // 'login'
        builder: (context, state) =>  LoginScreen(),
      ),


    ],
  );
}

