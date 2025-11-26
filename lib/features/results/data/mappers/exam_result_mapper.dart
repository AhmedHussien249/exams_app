import 'package:exams_app/features/results/data/models/cached_exam_result.dart';
import 'package:exams_app/features/results/domain/entity/exam_result_entity.dart';

extension ExamResultMapper on CachedExamResult {
  ExamResultEntity toEntity() {
    return ExamResultEntity(
      examId: examId,
      examTitle: examTitle,
      date: date,
      duration: duration,
      score: score,
      totalQuestions: totalQuestions,
      correctAnswersCount: correctAnswersCount,
      questions: questions.map((q) => q.toEntity()).toList(),
    );
  }
}

extension QuestionResultMapper on CachedQuestionResult {
  QuestionResultEntity toEntity() {
    return QuestionResultEntity(
      questionText: questionText,
      options: options,
      selectedAnswer: selectedAnswer,
      correctAnswer: correctAnswer,
      isCorrect: isCorrect,
    );
  }
}
