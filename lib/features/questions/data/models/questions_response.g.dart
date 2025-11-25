// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'questions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuestionsResponse _$QuestionsResponseFromJson(Map<String, dynamic> json) =>
    QuestionsResponse(
      message: json['message'] as String?,
      questions: (json['questions'] as List<dynamic>?)
          ?.map((e) => Question.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QuestionsResponseToJson(QuestionsResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'questions': instance.questions,
    };

Question _$QuestionFromJson(Map<String, dynamic> json) => Question(
  id: json['_id'] as String?,
  question: json['question'] as String?,
  answers: (json['answers'] as List<dynamic>?)
      ?.map((e) => Answer.fromJson(e as Map<String, dynamic>))
      .toList(),
  type: $enumDecodeNullable(_$TypeEnumMap, json['type']),
  correct: $enumDecodeNullable(_$CorrectEnumMap, json['correct']),
  subject: json['subject'] as String?,
  exam: json['exam'] == null
      ? null
      : Exam.fromJson(json['exam'] as Map<String, dynamic>),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$QuestionToJson(Question instance) => <String, dynamic>{
  '_id': instance.id,
  'question': instance.question,
  'answers': instance.answers,
  'type': _$TypeEnumMap[instance.type],
  'correct': _$CorrectEnumMap[instance.correct],
  'subject': instance.subject,
  'exam': instance.exam,
  'createdAt': instance.createdAt?.toIso8601String(),
};

const _$TypeEnumMap = {Type.SINGLE_CHOICE: 'single_choice'};

const _$CorrectEnumMap = {
  Correct.A1: 'A1',
  Correct.A2: 'A2',
  Correct.A3: 'A3',
  Correct.A4: 'A4',
};

Answer _$AnswerFromJson(Map<String, dynamic> json) => Answer(
  answer: json['answer'] as String?,
  key: $enumDecodeNullable(_$CorrectEnumMap, json['key']),
);

Map<String, dynamic> _$AnswerToJson(Answer instance) => <String, dynamic>{
  'answer': instance.answer,
  'key': _$CorrectEnumMap[instance.key],
};

Exam _$ExamFromJson(Map<String, dynamic> json) => Exam(
  id: json['_id'] as String?,
  title: json['title'] as String?,
  duration: (json['duration'] as num?)?.toInt(),
  subject: json['subject'] as String?,
  numberOfQuestions: (json['numberOfQuestions'] as num?)?.toInt(),
  active: json['active'] as bool?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$ExamToJson(Exam instance) => <String, dynamic>{
  '_id': instance.id,
  'title': instance.title,
  'duration': instance.duration,
  'subject': instance.subject,
  'numberOfQuestions': instance.numberOfQuestions,
  'active': instance.active,
  'createdAt': instance.createdAt?.toIso8601String(),
};
