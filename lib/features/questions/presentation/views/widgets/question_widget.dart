import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/questions/domain/entities/question_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionWidget extends StatelessWidget {
  final QuestionEntity question;
  final dynamic selectedAnswerKey;
  final Function(int) onAnswerSelected;

  const QuestionWidget({
    super.key,
    required this.question,
    required this.selectedAnswerKey,
    required this.onAnswerSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(question.questionText, style: TextStyles.font18Black),
          verticalSpace(24),
          ListView.builder(
            itemCount: question.options.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final optionText = question.options[index];
              final optionKey = question.answerKeys[index];

              return question.type == QuestionTypeEntity.singleChoice
                  ? _buildSingleChoiceOption(
                      context,
                      optionText,
                      optionKey,
                      index,
                    )
                  : _buildMultiChoiceOption(
                      context,
                      optionText,
                      optionKey,
                      index,
                    );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSingleChoiceOption(
    BuildContext context,
    String optionText,
    String optionKey,
    int index,
  ) {
    final bool isSelected = selectedAnswerKey == optionKey;

    return GestureDetector(
      onTap: () => onAnswerSelected(index),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsManager.mainBlue.withValues(alpha: 0.1)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? ColorsManager.mainBlue : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: optionKey,
              groupValue: selectedAnswerKey as String?,
              onChanged: (value) => onAnswerSelected(index),
              activeColor: ColorsManager.mainBlue,
            ),
            horizontalSpace(8),
            Expanded(
              child: Text(
                optionText,
                style: TextStyles.font14GrayLight.copyWith(
                  color: ColorsManager.textBlack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiChoiceOption(
    BuildContext context,
    String optionText,
    String optionKey,
    int index,
  ) {
    final List<String> currentSelections = List<String>.from(
      selectedAnswerKey ?? [],
    );
    final bool isSelected = currentSelections.contains(optionKey);

    return GestureDetector(
      onTap: () => onAnswerSelected(index),
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsManager.mainBlue.withValues(alpha: 0.1)
              : Colors.grey[100],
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
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            horizontalSpace(8),
            Expanded(
              child: Text(
                optionText,
                style: TextStyles.font14GrayLight.copyWith(
                  color: ColorsManager.textBlack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
