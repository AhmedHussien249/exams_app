import 'dart:convert';

class CachedExamResult {
  final String userId;
  final String examId;
  final String examTitle;
  final String date;
  final int duration;
  final int score;
  final int totalQuestions;
  final int correctAnswersCount;
  final List<CachedQuestionResult> questions;

  CachedExamResult({
    required this.userId,
    required this.examId,
    required this.examTitle,
    required this.date,
    required this.duration,
    required this.score,
    required this.totalQuestions,
    required this.correctAnswersCount,
    required this.questions,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'examId': examId,
      'examTitle': examTitle,
      'date': date,
      'duration': duration,
      'score': score,
      'totalQuestions': totalQuestions,
      'correctAnswersCount': correctAnswersCount,
      'questions': questions.map((x) => x.toMap()).toList(),
    };
  }

  factory CachedExamResult.fromMap(Map<String, dynamic> map) {
    return CachedExamResult(
      userId: map['userId'] ?? '',
      examId: map['examId'] ?? '',
      examTitle: map['examTitle'] ?? 'Unknown Exam',
      date: map['date'] ?? '',
      duration: map['duration']?.toInt() ?? 0,
      score: map['score']?.toInt() ?? 0,
      totalQuestions: map['totalQuestions']?.toInt() ?? 0,
      correctAnswersCount: map['correctAnswersCount']?.toInt() ?? 0,
      questions: List<CachedQuestionResult>.from(
          map['questions']?.map((x) => CachedQuestionResult.fromMap(x)) ?? []),
    );
  }

  String toJson() => json.encode(toMap());

  factory CachedExamResult.fromJson(String source) =>
      CachedExamResult.fromMap(json.decode(source));
}

class CachedQuestionResult {
  final String questionText;
  final List<String> options;
  final String selectedAnswer;
  final String correctAnswer;
  final bool isCorrect;

  CachedQuestionResult({
    required this.questionText,
    required this.options,
    required this.selectedAnswer,
    required this.correctAnswer,
    required this.isCorrect,
  });

  Map<String, dynamic> toMap() {
    return {
      'questionText': questionText,
      'options': options,
      'selectedAnswer': selectedAnswer,
      'correctAnswer': correctAnswer,
      'isCorrect': isCorrect,
    };
  }

  factory CachedQuestionResult.fromMap(Map<String, dynamic> map) {
    return CachedQuestionResult(
      questionText: map['questionText'] ?? '',
      options: List<String>.from(map['options'] ?? []),
      selectedAnswer: map['selectedAnswer'] ?? '',
      correctAnswer: map['correctAnswer'] ?? '',
      isCorrect: map['isCorrect'] ?? false,
    );
  }
}
