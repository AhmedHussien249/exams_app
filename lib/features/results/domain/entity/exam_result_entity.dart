class ExamResultEntity {
  final String examId;
  final String examTitle;
  final String date;
  final int duration;
  final int score;
  final int totalQuestions;
  final int correctAnswersCount;
  final List<QuestionResultEntity> questions;

  ExamResultEntity({
    required this.examId,
    required this.examTitle,
    required this.date,
    required this.duration,
    required this.score,
    required this.totalQuestions,
    required this.correctAnswersCount,
    required this.questions,
  });
}

class QuestionResultEntity {
  final String questionText;
  final List<String> options;
  final String selectedAnswer;
  final String correctAnswer;
  final bool isCorrect;

  QuestionResultEntity({
    required this.questionText,
    required this.options,
    required this.selectedAnswer,
    required this.correctAnswer,
    required this.isCorrect,
  });
}
