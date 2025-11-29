import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_events.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_states.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_view_model.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/question_page_view.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/question_progress_indicator.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/questions_navigation_button.dart';
import 'package:flutter/material.dart';

class QuestionsBodyContent extends StatelessWidget {
  final QuestionsStates state;
  final QuestionsViewModel viewModel;
  final String examId;

  const QuestionsBodyContent({
    super.key,
    required this.state,
    required this.viewModel,
    required this.examId,
  });

  @override
  Widget build(BuildContext context) {
    if (state.examState?.isLoading == true) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.examState?.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("${AppStrings.errorLabel}${state.examState!.errorMessage}"),
            verticalSpace(context, 16),
            ElevatedButton(
              onPressed: () => viewModel.doIntent(LoadExamEvent(examId)),
              child: const Text(AppStrings.tryagain),
            ),
          ],
        ),
      );
    }

    if (state.examState?.data != null) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                verticalSpace(context, 16),
                QuestionProgressIndicator(
                  currentPage: state.currentPage,
                  totalQuestions: state.questions.length,
                ),
                verticalSpace(context, 24),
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
                verticalSpace(context, 24),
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
                verticalSpace(context, 32),
              ],
            ),
          ),
        ),
      );
    }

    return const Center(child: Text(AppStrings.initializing));
  }
}
