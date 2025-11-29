import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/results/presentation/views/widgets/answer_result_row.dart';
import 'package:flutter/material.dart';

class QuestionResultCard extends StatelessWidget {
  final String questionText;
  final List<String> options;
  final String selectedAnswer;
  final String correctAnswer;

  const QuestionResultCard({
    super.key,
    required this.questionText,
    required this.options,
    required this.selectedAnswer,
    required this.correctAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            questionText,
            style: TextStyles.font16Black(
              context,
            ).copyWith(fontWeight: FontWeight.w600),
          ),
          verticalSpace(context, 16),
          ...options.map((optionText) {
            final isCorrect = (optionText == correctAnswer);
            final isSelected = (optionText == selectedAnswer);

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AnswerResultRow(
                text: optionText,
                isCorrect: isCorrect,
                isSelected: isSelected,
              ),
            );
          }),
        ],
      ),
    );
  }
}
