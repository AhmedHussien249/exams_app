import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/questions/domain/entities/question_data_entity.dart';
import 'package:exams_app/features/questions/domain/entities/question_entity.dart';

class QuestionsStates {
  final BaseState<QuestionsDataEntity>? examState;

  final BaseState<QuestionsResult>? submitState;

  final List<QuestionEntity> questions;
  final int currentPage;
  final Map<String, dynamic> userAnswers;
  final int timeLeftInSeconds;
  final String timerText;
  final bool isFirstPage;
  final bool isLastPage;

  QuestionsStates({
    this.examState,
    this.submitState,
    this.questions = const [],
    this.currentPage = 0,
    this.userAnswers = const {},
    this.timeLeftInSeconds = 0,
    this.timerText = "00:00",
    this.isFirstPage = true,
    this.isLastPage = false,
  });

  QuestionsStates copyWith({
    BaseState<QuestionsDataEntity>? examState,
    BaseState<QuestionsResult>? submitState,
    List<QuestionEntity>? questions,
    int? currentPage,
    Map<String, dynamic>? userAnswers,
    int? timeLeftInSeconds,
    String? timerText,
    bool? isFirstPage,
    bool? isLastPage,
  }) {
    return QuestionsStates(
      examState: examState ?? this.examState,
      submitState: submitState ?? this.submitState,
      questions: questions ?? this.questions,
      currentPage: currentPage ?? this.currentPage,
      userAnswers: userAnswers ?? this.userAnswers,
      timeLeftInSeconds: timeLeftInSeconds ?? this.timeLeftInSeconds,
      timerText: timerText ?? this.timerText,
      isFirstPage: isFirstPage ?? this.isFirstPage,
      isLastPage: isLastPage ?? this.isLastPage,
    );
  }
}
