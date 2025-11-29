import 'package:exams_app/features/questions/domain/entities/question_entity.dart';

class QuestionsDataEntity {
  final List<QuestionEntity> questions;
  final int durationInMinutes;
  final String examTitle;

  QuestionsDataEntity({
    required this.questions,
    required this.durationInMinutes,
    required this.examTitle,
  });
}

class QuestionsResult {
  final int scorePercentage;
  final int correctAnswers;
  final int incorrectAnswers;

  QuestionsResult({
    required this.scorePercentage,
    required this.correctAnswers,
    required this.incorrectAnswers,
  });
}
