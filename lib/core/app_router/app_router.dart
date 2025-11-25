// lib/core/routing/app_router.dart

import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_events.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_view_model.dart';
import 'package:exams_app/features/exam_tab/presentation/views/screens/exam_details_view.dart';
import 'package:exams_app/features/exam_tab/presentation/views/screens/exam_tap_view.dart';
import 'package:exams_app/features/forget_password/presentation/views/screen/forget_password_page_view.dart';
import 'package:exams_app/features/home/presentation/view/screens/home_screen.dart';
import 'package:exams_app/features/login/presentation/views/screens/login_screen.dart';
import 'package:exams_app/features/sign_up/presentation/views/screens/sign_up_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    initialLocation: _getInitialRoute(),
    routes: [
      /// ====== LOGIN SCREEN ======
      GoRoute(
        path: Routes.loginPath,
        name: Routes.loginName,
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
  builder: (context, state) {
    return BlocProvider(
      create: (_) => getIt<ExamsViewModel>()..doIntent(GetAllExamsEvents()),
      child: const ExamTapView(),
    );
  },
),

     GoRoute(
  name: Routes.examDetailsName,
  path: Routes.examDetailsPath,
  builder: (context, state) {
    final exam = state.extra as ExamEntity;
    return ExamDetailsView(exam: exam);
  },
),

    ],
  );
  static String _getInitialRoute() {
    final prefs = getIt<AppPreferences>();

    final bool isLoggedIn = prefs.isLoggedIn();
    final bool isRemembered = prefs.isRemembered();

    if (isLoggedIn && isRemembered) {
      return Routes.homePath;
    }

    return Routes.loginPath;
  }
}
