import 'package:exams_app/features/questions/domain/entities/question_entity.dart';
import 'package:exams_app/features/questions/presentation/views/widgets/question_widget.dart';
import 'package:flutter/material.dart';

class QuestionPageView extends StatelessWidget {
  final PageController pageController;
  final List<QuestionEntity> questions;
  final Map<String, dynamic> userAnswers;
  final Function(String, dynamic) onAnswerSelected;

  const QuestionPageView({
    super.key,
    required this.pageController,
    required this.questions,
    required this.userAnswers,
    required this.onAnswerSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        controller: pageController,
        itemCount: questions.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final question = questions[index];

          final selectedKey = userAnswers[question.id];

          return QuestionWidget(
            question: question,
            selectedAnswerKey: selectedKey,
            onAnswerSelected: (answerIndex) {
              onAnswerSelected(question.id, answerIndex);
            },
          );
        },
      ),
    );
  }
}
