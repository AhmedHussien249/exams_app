import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/features/questions/domain/entities/question_data_entity.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_states.dart';
import 'package:exams_app/features/questions/presentation/view_model/questions_view_model.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/questions_app_bar.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/questions_body_content.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/show_time_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class QuestionsScreenBody extends StatelessWidget {
  final String examId;

  const QuestionsScreenBody({super.key, required this.examId});

  void _navigateToScore(BuildContext context, QuestionsResult result) {
    context.pushReplacementNamed(
      Routes.examScoreName,
      extra: <String, dynamic>{
        'scorePercentage': result.scorePercentage,
        'correctAnswers': result.correctAnswers,
        'incorrectAnswers': result.incorrectAnswers,
        'resultEntity': result.resultEntity,
      },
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
            showExamTimeoutDialog(
              context: context,
              onViewScore: () => _navigateToScore(context, result),
            );
          } else {
            _navigateToScore(context, result);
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
          body: QuestionsBodyContent(
            state: state,
            viewModel: viewModel,
            examId: examId,
          ),
        );
      },
    );
  }
}
