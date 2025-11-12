// lib/core/routing/app_router.dart

import 'package:exams_app/features/exam_tab/presentation/views/screens/exam_details_view.dart';
import 'package:exams_app/features/exam_tab/presentation/views/screens/exam_tap_view.dart';
import 'package:exams_app/features/forget_password/presentation/views/screen/forget_password_page_view.dart';
import 'package:exams_app/features/home/presentation/view/screens/home_screen.dart';
import 'package:exams_app/features/login/presentation/views/screens/login_screen.dart';
import 'package:exams_app/features/sign_up/presentation/views/screens/sign_up_screen.dart';
import 'package:go_router/go_router.dart';

/// ====== Define all routes and route names ======
class Routes {
  static const String loginPath = '/login';
  static const String signupPath = '/signup';
  static const String forgetPasswordFlowPath = '/forget-password-flow';

  static const String loginName = 'login';
  static const String signupName = 'signup';
  static const String forgetPasswordFlowName = 'forgetPasswordFlow';

  static const String homePath = '/home';
  static const String homeName = 'home';
  static const String examTapPath = '/exam-tap';
  static const String examTapName = 'examTap';
  static const String examDetailsPath = '/exam-details';
  static const String examDetailsName = 'examDetails';
}

/// ====== Main App Router ======
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.examTapPath,
    routes: [
      /// ====== LOGIN SCREEN ======
      GoRoute(
        path: Routes.loginPath, // '/login'
        name: Routes.loginName, // 'login'
        builder: (context, state) => LoginScreen(),
      ),

      /// ====== SIGN UP SCREEN ======
      GoRoute(
        path: Routes.signupPath,
        name: Routes.signupName,
        builder: (context, state) => const SignupScreen(),
      ),

      /// ====== FORGET PASSWORD FLOW (PageView with Bloc) ======
      GoRoute(
        path: Routes.forgetPasswordFlowPath,
        name: Routes.forgetPasswordFlowName,
        builder: (context, state) => const ForgetPasswordPageView(),
      ),
      GoRoute(
        path: Routes.homePath,
        name: Routes.homeName,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.examTapPath,
        name: Routes.examTapName,
        builder: (context, state) => const ExamTapView(),
      ),
      GoRoute(
        path: Routes.examDetailsPath,
        name: Routes.examDetailsName,
        builder: (context, state) => const ExamDetailsView(),
      ),
    ],
  );
}
