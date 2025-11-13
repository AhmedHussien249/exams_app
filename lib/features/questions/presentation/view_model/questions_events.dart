sealed class QuestionsEvents {}

class LoadExamEvent extends QuestionsEvents {
  final String examId;
  LoadExamEvent(this.examId);
}

class InitQuestions extends QuestionsEvents {}

class DisposeQuestions extends QuestionsEvents {}

class TimerTick extends QuestionsEvents {}

class AnswerQuestionEvent extends QuestionsEvents {
  final String questionId;
  final int answerIndex;
  AnswerQuestionEvent({required this.questionId, required this.answerIndex});
}

class NextPageEvent extends QuestionsEvents {}

class PrevPageEvent extends QuestionsEvents {}

class PageChangedEvent extends QuestionsEvents {
  final int page;
  PageChangedEvent(this.page);
}

class SubmitExamEvent extends QuestionsEvents {}
