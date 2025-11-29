import 'package:exams_app/features/questions/domain/entities/question_entity.dart';

class QuestionsDataEntity {
  final List<QuestionEntity> questions;
  final int durationInMinutes;
  final String examTitle;
  final String id;

  QuestionsDataEntity({
    required this.questions,
    required this.durationInMinutes,
    required this.examTitle,
    required this.id,
  });
}

class QuestionsResult {
  final int scorePercentage;
  final int correctAnswers;
  final int incorrectAnswers;
  final dynamic
  resultEntity; // Using dynamic to avoid circular dependency if Entity is not imported, but better to import it.

  QuestionsResult({
    required this.scorePercentage,
    required this.correctAnswers,
    required this.incorrectAnswers,
    this.resultEntity,
  });
}
