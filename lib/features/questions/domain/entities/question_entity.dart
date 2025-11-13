enum QuestionTypeEntity { singleChoice, multiChoice }

class QuestionEntity {
  final String id;
  final String questionText;
  final List<String> options;
  final QuestionTypeEntity type;
  final String correctKey;
  final List<String> answerKeys;

  QuestionEntity({
    required this.id,
    required this.questionText,
    required this.options,
    required this.type,
    required this.correctKey,
    required this.answerKeys,
  });
}
