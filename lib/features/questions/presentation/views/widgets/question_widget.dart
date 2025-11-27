import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/questions/domain/entities/question_entity.dart';
import 'package:flutter/material.dart';

import 'single_choice_option.dart';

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

                return SingleChoiceOption(
                  optionText: optionText,
                  optionKey: optionKey,
                  index: index,
                  selectedAnswerKey: selectedAnswerKey,
                  onAnswerSelected: onAnswerSelected,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
