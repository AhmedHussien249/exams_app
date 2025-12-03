import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/edit_profile/presentation/views/screens/edit_profile_screen.dart';
import 'package:exams_app/features/edit_profile/presentation/views/screens/reset_password_screen.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_events.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_view_model.dart';
import 'package:exams_app/features/exam_tab/presentation/views/screens/exam_details_view.dart';
import 'package:exams_app/features/exam_tab/presentation/views/screens/exam_tap_view.dart';
import 'package:exams_app/features/forget_password/presentation/views/screen/forget_password_page_view.dart';
import 'package:exams_app/features/home/presentation/views/screens/home_screen.dart';
import 'package:exams_app/features/login/presentation/views/screens/login_screen.dart';
import 'package:exams_app/features/questions/presentation/views/screens/exam_score.dart';
import 'package:exams_app/features/questions/presentation/views/screens/questions_screen.dart';
import 'package:exams_app/features/results/domain/entity/exam_result_entity.dart';
import 'package:exams_app/features/results/presentation/views/screens/result_details_screen.dart';
import 'package:exams_app/features/sign_up/presentation/views/screens/sign_up_screen.dart';
import 'package:flutter/material.dart';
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

  static const String questionsPath = '/questions';
  static const String questionName = 'questions';

  static const String examScorePath = '/exam-score';
  static const String examScoreName = 'exam-score';
  static const String examTapPath = '/exam-tap';
  static const String examTapName = 'examTap';
  static const String examDetailsPath = '/exam-details';
  static const String examDetailsName = 'examDetails';
  static const String resultDetailsPath = '/result-details';
  static const String resultDetailsName = 'resultDetails';
  static const String editProfilePath = '/edit-profile';
  static const String editProfileName = 'editprofile';
  static const String resetPasswordPath = '/reset-password';
  static const String resetPasswordName = 'resetPassword';
}

/// ====== Main App Router ======
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: _getInitialRoute(),
    navigatorKey: getIt<GlobalKey<NavigatorState>>(),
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

      /// ====== HOME SCREEN ======
      GoRoute(
        path: Routes.homePath,
        name: Routes.homeName,
        builder: (context, state) => const HomeScreen(),
      ),

      /// ====== EXAM TAP SCREEN ======
      GoRoute(
        path: Routes.examTapPath,
        name: Routes.examTapName,
        builder: (context, state) {
          final subjectTitle = state.extra as String? ?? 'Subject';
          return BlocProvider(
            create: (_) =>
                getIt<ExamsViewModel>()..doIntent(GetAllExamsEvents()),
            child: ExamTapView(subjectTitle: subjectTitle),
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

      /// ====== EXAM SCREEN ======
      GoRoute(
        path: Routes.questionsPath,
        name: Routes.questionName,
        builder: (context, state) {
          final examId = state.extra as String;
          return QuestionsScreen(examId: examId);
        },
      ),

      /// ====== EDITE PROFILE SCREEN ======
      GoRoute(
        path: Routes.editProfilePath,
        name: Routes.editProfileName,
        builder: (context, state) {
          return const EditProfileScreen();
        },
      ),

      /// ====== RESET PASSWORD SCREEN ======
      GoRoute(
        path: Routes.resetPasswordPath,
        name: Routes.resetPasswordName,
        builder: (context, state) {
          return const ResetPasswordScreen();
        },
      ),
      GoRoute(
        path: Routes.examScorePath,
        name: Routes.examScoreName,
        builder: (context, state) {
          // We get the results passed as 'extra'
          final results = state.extra as Map<String, dynamic>?;
          if (results == null) {
            return const Scaffold(
              body: Center(child: Text("No score data provided")),
            );
          }
          return ExamScoreScreen(
            scorePercentage: results['scorePercentage'] as int,
            correctAnswers: results['correctAnswers'] as int,
            incorrectAnswers: results['incorrectAnswers'] as int,
            resultEntity: results['resultEntity'] as ExamResultEntity?,
          );
        },
      ),

      /// ====== ANSWERS SCREEN (UPDATED) ======
      GoRoute(
        path: Routes.resultDetailsPath,
        name: Routes.resultDetailsName,
        builder: (context, state) {
          final result = state.extra;
          if (result is! ExamResultEntity) {
            return const Scaffold(
              body: Center(child: Text("Invalid result data")),
            );
          }
          return ResultDetailsScreen(result: result);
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
