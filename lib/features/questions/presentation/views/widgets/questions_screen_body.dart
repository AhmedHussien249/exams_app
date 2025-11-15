import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/questions/domain/entities/question_data_entity.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_events.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_states.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_view_model.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/question_page_view.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/question_progress_indicator.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/questions_app_bar.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/questions_navigation_button.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/time_out_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class QuestionsScreenBody extends StatefulWidget {
  const QuestionsScreenBody({super.key});

  @override
  State<QuestionsScreenBody> createState() => _QuestionsScreenBodyState();
}

class _QuestionsScreenBodyState extends State<QuestionsScreenBody> {
  late final QuestionsViewModel _viewModel;
  final String _examId = "6700707030a3c3c1944a9c5d";

  @override
  void initState() {
    super.initState();
    _viewModel = context.read<QuestionsViewModel>();
    _viewModel.doIntent(LoadExamEvent(_examId));
  }

  void _navigateToScore(QuestionsResult result) {
    if (!mounted) return;

    context.pushReplacementNamed(
      Routes.examScoreName,
      extra: <String, dynamic>{
        'scorePercentage': result.scorePercentage,
        'correctAnswers': result.correctAnswers,
        'incorrectAnswers': result.incorrectAnswers,
      },
    );
  }

  void _showTimeoutDialog(BuildContext context, QuestionsResult result) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => TimeoutDialog(
        onViewScore: () {
          Navigator.of(dialogContext).pop();
          _navigateToScore(result);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<QuestionsViewModel, QuestionsStates>(
      listenWhen: (previous, current) {
        return previous.submitState != current.submitState &&
            current.submitState?.data != null;
      },
      listener: (context, state) {
        final result = state.submitState!.data;
        if (result != null) {
          if (state.timeLeftInSeconds <= 0) {
            _showTimeoutDialog(context, result);
          } else {
            _navigateToScore(result);
          }
        }
      },
      builder: (context, state) {
        final viewModel = context.read<QuestionsViewModel>();

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: QuestionsAppBar(
            timerText: state.timerText,
            timeLeftInSeconds: state.timeLeftInSeconds,
          ),
          body: _buildBodyContent(context, state, viewModel),
        );
      },
    );
  }

  Widget _buildBodyContent(
    BuildContext context,
    QuestionsStates state,
    QuestionsViewModel viewModel,
  ) {
    if (state.examState?.isLoading == true) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.examState?.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Error: ${state.examState!.errorMessage}"),
            verticalSpace(16),
            ElevatedButton(
              onPressed: () => viewModel.doIntent(LoadExamEvent(_examId)),
              child: const Text(AppStrings.tryagain),
            ),
          ],
        ),
      );
    }

    if (state.examState?.data != null) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            verticalSpace(16),
            QuestionProgressIndicator(
              currentPage: state.currentPage,
              totalQuestions: state.questions.length,
            ),
            verticalSpace(24),
            QuestionPageView(
              pageController: viewModel.pageController,
              questions: state.questions,
              userAnswers: state.userAnswers,
              onAnswerSelected: (questionId, answerIndex) {
                viewModel.doIntent(
                  AnswerQuestionEvent(
                    questionId: questionId,
                    answerIndex: answerIndex,
                  ),
                );
              },
            ),
            verticalSpace(24),
            QuestionsNavigationButtons(
              currentPage: state.currentPage,
              totalQuestions: state.questions.length,
              onPrevPage: () => viewModel.doIntent(PrevPageEvent()),
              onNextOrSubmit: () {
                if (state.isLastPage) {
                  viewModel.doIntent(SubmitExamEvent());
                } else {
                  viewModel.doIntent(NextPageEvent());
                }
              },
            ),
            verticalSpace(32),
          ],
        ),
      );
    }

    return const Center(child: Text("Initializing..."));
  }
}
