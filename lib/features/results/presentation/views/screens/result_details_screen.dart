import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/results/domain/entity/exam_result_entity.dart';
import 'package:exams_app/features/results/presentation/views/widgets/question_result_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ResultDetailsScreen extends StatelessWidget {
  final ExamResultEntity result;

  const ResultDetailsScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: ColorsManager.textWhite,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: ColorsManager.textBlack,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          '${AppStrings.answers} ',
          style: TextStyles.font20Black(context),
        ),
        backgroundColor: ColorsManager.textWhite,
        elevation: 0,
        centerTitle: true,
        surfaceTintColor: ColorsManager.textWhite,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView.separated(
              itemCount: result.questions.length,
              separatorBuilder: (context, index) => verticalSpace(context, 24),
              itemBuilder: (context, index) {
                final question = result.questions[index];
                return QuestionResultCard(
                  questionText: question.questionText,
                  options: question.options,
                  selectedAnswer: question.selectedAnswer,
                  correctAnswer: question.correctAnswer,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
