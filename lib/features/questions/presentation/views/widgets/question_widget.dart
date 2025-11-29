import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/questions/domain/entities/question_entity.dart';
import 'package:flutter/material.dart';

class QuestionWidget extends StatelessWidget {
  final QuestionEntity question;
  final String? selectedAnswerKey;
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
          Text(question.questionText, style: TextStyles.font18Black(context)),
          verticalSpace(context, 24),
          RadioGroup<String>(
            groupValue: selectedAnswerKey,
            onChanged: (value) {
              if (value != null) {
                final index = question.answerKeys.indexOf(value);
                if (index != -1) {
                  onAnswerSelected(index);
                }
              }
            },
            child: ListView.builder(
              itemCount: question.options.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final optionText = question.options[index];
                final optionKey = question.answerKeys[index];
                final isSelected = selectedAnswerKey == optionKey;

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorsManager.mainBlue.withValues(alpha: 0.1)
                        : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? ColorsManager.mainBlue
                          : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: RadioListTile<String>(
                    title: Text(
                      optionText,
                      style: TextStyles.font14GrayLight(
                        context,
                      ).copyWith(color: ColorsManager.textBlack),
                    ),
                    value: optionKey,
                    activeColor: ColorsManager.mainBlue,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(
                      horizontal: VisualDensity.minimumDensity,
                      vertical: VisualDensity.minimumDensity,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
