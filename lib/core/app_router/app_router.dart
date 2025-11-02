// lib/core/routing/app_router.dart

import 'package:exams_app/features/forget_password/presentation/views/screen/forget_password_screen.dart';
import 'package:exams_app/features/home/presentation/view/screens/home_screen.dart';
import 'package:exams_app/features/login/presentation/views/screens/login_screen.dart';
import 'package:exams_app/features/sign_up/presentation/views/screens/sign_up_screen.dart';
import 'package:go_router/go_router.dart';




class Routes {
  static const String loginPath = '/login';
  static const String signupPath = '/signup';
  static const String forgetPasswordPath = '/forget-password';
  static const String homePath = '/home-screen';

  static const String loginName = 'login';
  static const String signupName = 'signup';
  static const String forgetPasswordName = 'forgetPassword';
  static const String homeName = 'homeScreen';

}


class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.loginPath,
    routes: [
      GoRoute(
        path: Routes.loginPath,              // '/login'
        name: Routes.loginName,              // 'login'
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.signupPath,             // '/signup'
        name: Routes.signupName,             // 'signup'
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: Routes.forgetPasswordPath,     // '/forget-password'
        name: Routes.forgetPasswordName,     // 'forgetPassword'
        builder: (context, state) => const ForgetPasswordScreen(),
      ),
      GoRoute(
        path: Routes.homePath,    
        name: Routes.homeName,     
        builder: (context, state) => const HomeScreen(),
      ),
    ],
  );
}

