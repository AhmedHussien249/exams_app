import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/results/presentation/views/widgets/answer_result_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionResultCard extends StatelessWidget {
  const QuestionResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select the correctly punctuated sentence.',
            style: TextStyles.font16Black
                .copyWith(fontWeight: FontWeight.w600),
          ),
          verticalSpace(16),
          const AnswerResultRow(
            text: 'Its going to rain today.',
            isCorrect: true,
            isSelected: true,
          ),
          verticalSpace(10),
          const AnswerResultRow(
            text: 'It\'s going to rain today.',
            isCorrect: false,
            isSelected: false,
          ),
          verticalSpace(10),
          const AnswerResultRow(
            text: 'Its going to rain today.',
            isCorrect: false,
            isSelected: true,
          ),
          verticalSpace(10),
          const AnswerResultRow(
            text: 'Its going to rain today.',
            isCorrect: false,
            isSelected: false,
          ),
        ],
      ),
    );
  }
}
