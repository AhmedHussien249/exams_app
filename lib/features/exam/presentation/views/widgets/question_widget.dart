
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/exam/presentation/views/screens/exam_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionWidget extends StatelessWidget {
  final Question question;
  final dynamic selectedAnswer;
  final Function(dynamic) onAnswerSelected;

  const QuestionWidget({
    Key? key,
    required this.question,
    required this.selectedAnswer,
    required this.onAnswerSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question.questionText,
            style: TextStyles.font18Black,
          ),
          verticalSpace(24),
          ListView.builder(
            itemCount: question.options.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final optionText = question.options[index];
              return question.type == QuestionType.singleChoice
                  ? _buildSingleChoiceOption(context, optionText, index)
                  : _buildMultiChoiceOption(context, optionText, index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSingleChoiceOption(
      BuildContext context, String optionText, int index) {
    final bool isSelected = selectedAnswer == index;
    return GestureDetector(
      onTap: () => onAnswerSelected(index),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? ColorsManager.mainBlue.withOpacity(0.1) : Colors.grey[100],
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? ColorsManager.mainBlue : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Radio<int>(
              value: index,
              groupValue: selectedAnswer as int?,
              onChanged: (value) => onAnswerSelected(value),
              activeColor: ColorsManager.mainBlue,
            ),
            horizontalSpace(8),
            Expanded(
              child: Text(optionText,
                  style: TextStyles.font14GrayLight
                      .copyWith(color: ColorsManager.textBlack)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiChoiceOption(
      BuildContext context, String optionText, int index) {
    final List<int> currentSelections = List<int>.from(selectedAnswer ?? []);
    final bool isSelected = currentSelections.contains(index);

    return GestureDetector(
      onTap: () => onAnswerSelected(index),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? ColorsManager.mainBlue.withOpacity(0.1) : Colors.grey[100],
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? ColorsManager.mainBlue : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Checkbox(
              value: isSelected,
              onChanged: (value) => onAnswerSelected(index),
              activeColor: ColorsManager.mainBlue,
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
            ),
            horizontalSpace(8),
            Expanded(
              child: Text(optionText,
                  style: TextStyles.font14GrayLight
                      .copyWith(color: ColorsManager.textBlack)),
            ),
          ],
        ),
      ),
    );
  }
}