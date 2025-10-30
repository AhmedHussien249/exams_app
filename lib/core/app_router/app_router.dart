// lib/core/routing/app_router.dart

import 'package:exams_app/features/forget_password/presentation/views/screen/email_verification_screen.dart';
import 'package:exams_app/features/forget_password/presentation/views/screen/forget_password_screen.dart';
import 'package:exams_app/features/forget_password/presentation/views/screen/reset_password_screen.dart';
import 'package:exams_app/features/login/presentation/views/screens/login_screen.dart';
import 'package:exams_app/features/sign_up/presentation/views/screens/sign_up_screen.dart';
import 'package:go_router/go_router.dart';




class Routes {
  static const String loginPath = '/login';
  static const String signupPath = '/signup';
  static const String forgetPasswordPath = '/forget-password';
  static const String verificationEmailPath = '/verification-email';
  static const String resetPasswordPath = '/reset-password';

  static const String loginName = 'login';
  static const String signupName = 'signup';
  static const String forgetPasswordName = 'forgetPassword';
  static const String verificationEmailName = 'verificationEmail';
    static const String resetPasswordName = 'resetPassword';


}


class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.forgetPasswordPath,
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
        path: Routes.verificationEmailPath,     // '/forget-password'
        name: Routes.verificationEmailName,     // 'forgetPassword'
        builder: (context, state) => const EmailVerificationScreen(),
      ),
      GoRoute(
        path: Routes.resetPasswordPath,     // '/forget-password'
        name: Routes.resetPasswordName,     // 'forgetPassword'
        builder: (context, state) => const ResetPasswordScreen(),
      ),
    ],
  );
}

