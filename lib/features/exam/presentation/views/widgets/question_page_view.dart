
import 'package:exams_app/features/exam/presentation/views/screens/exam_screen.dart';
import 'package:exams_app/features/exam/presentation/views/widgets/question_widget.dart';
import 'package:flutter/material.dart';

class QuestionPageView extends StatelessWidget {
  final PageController pageController;
  final List<Question> questions;
  final Map<String, dynamic> userAnswers;
  final Function(String, dynamic) onAnswerSelected;

  const QuestionPageView({
    Key? key,
    required this.pageController,
    required this.questions,
    required this.userAnswers,
    required this.onAnswerSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: PageView.builder(
        controller: pageController,
        itemCount: questions.length,
        physics: const NeverScrollableScrollPhysics(), // لمنع السحب
        itemBuilder: (context, index) {
          final question = questions[index];
          return QuestionWidget(
            question: question,
            selectedAnswer: userAnswers[question.id],
            onAnswerSelected: (answer) {
              onAnswerSelected(question.id, answer);
            },
          );
        },
      ),
    );
  }
}