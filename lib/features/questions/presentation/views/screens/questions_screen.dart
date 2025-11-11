import 'package:exams_app/features/questions/presentation/views/widgets/questions_screen_body.dart';
import 'package:flutter/material.dart';

enum QuestionType { singleChoice, multiChoice }

class Question {
  final String id;
  final String questionText;
  final List<String> options;
  final QuestionType type;

  Question({
    required this.id,
    required this.questionText,
    required this.options,
    required this.type,
  });
}

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const QuestionsScreenBody();
  }
}
