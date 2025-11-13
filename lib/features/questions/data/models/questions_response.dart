//

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'questions_response.g.dart';

QuestionsResponse questionsResponseFromJson(String str) => QuestionsResponse.fromJson(json.decode(str));

String questionsResponseToJson(QuestionsResponse data) => json.encode(data.toJson());

@JsonSerializable()
class QuestionsResponse {
    @JsonKey(name: "message")
    String? message;
    @JsonKey(name: "questions")
    List<Question>? questions;

    QuestionsResponse({
        this.message,
        this.questions,
    });

    factory QuestionsResponse.fromJson(Map<String, dynamic> json) => _$QuestionsResponseFromJson(json);

    Map<String, dynamic> toJson() => _$QuestionsResponseToJson(this);
}

@JsonSerializable()
class Question {
    @JsonKey(name: "_id")
    String? id;
    @JsonKey(name: "question")
    String? question;
    @JsonKey(name: "answers")
    List<Answer>? answers;
    @JsonKey(name: "type")
    Type? type;
    @JsonKey(name: "correct")
    Correct? correct;
    @JsonKey(name: "subject")
    dynamic subject;
    @JsonKey(name: "exam")
    Exam? exam;
    @JsonKey(name: "createdAt")
    DateTime? createdAt;

    Question({
        this.id,
        this.question,
        this.answers,
        this.type,
        this.correct,
        this.subject,
        this.exam,
        this.createdAt,
    });

    factory Question.fromJson(Map<String, dynamic> json) => _$QuestionFromJson(json);

    Map<String, dynamic> toJson() => _$QuestionToJson(this);
}

@JsonSerializable()
class Answer {
    @JsonKey(name: "answer")
    String? answer;
    @JsonKey(name: "key")
    Correct? key;

    Answer({
        this.answer,
        this.key,
    });

    factory Answer.fromJson(Map<String, dynamic> json) => _$AnswerFromJson(json);

    Map<String, dynamic> toJson() => _$AnswerToJson(this);
}

enum Correct {
    @JsonValue("A1")
    A1,
    @JsonValue("A2")
    A2,
    @JsonValue("A3")
    A3,
    @JsonValue("A4")
    A4
}

final correctValues = EnumValues({
    "A1": Correct.A1,
    "A2": Correct.A2,
    "A3": Correct.A3,
    "A4": Correct.A4
});

@JsonSerializable()
class Exam {
    @JsonKey(name: "_id")
    Id? id;
    @JsonKey(name: "title")
    Title? title;
    @JsonKey(name: "duration")
    int? duration;
    @JsonKey(name: "subject")
    Subject? subject;
    @JsonKey(name: "numberOfQuestions")
    int? numberOfQuestions;
    @JsonKey(name: "active")
    bool? active;
    @JsonKey(name: "createdAt")
    DateTime? createdAt;

    Exam({
        this.id,
        this.title,
        this.duration,
        this.subject,
        this.numberOfQuestions,
        this.active,
        this.createdAt,
    });

    factory Exam.fromJson(Map<String, dynamic> json) => _$ExamFromJson(json);

    Map<String, dynamic> toJson() => _$ExamToJson(this);
}

enum Id {
    @JsonValue("6700707030a3c3c1944a9c5d")
    THE_6700707030_A3_C3_C1944_A9_C5_D
}

final idValues = EnumValues({
    "6700707030a3c3c1944a9c5d": Id.THE_6700707030_A3_C3_C1944_A9_C5_D
});

enum Subject {
    @JsonValue("670039c3728c92b7fdf43506")
    THE_670039_C3728_C92_B7_FDF43506
}

final subjectValues = EnumValues({
    "670039c3728c92b7fdf43506": Subject.THE_670039_C3728_C92_B7_FDF43506
});

enum Title {
    @JsonValue("JavaScript Quiz")
    JAVA_SCRIPT_QUIZ
}

final titleValues = EnumValues({
    "JavaScript Quiz": Title.JAVA_SCRIPT_QUIZ
});

enum Type {
    @JsonValue("single_choice")
    SINGLE_CHOICE
}

final typeValues = EnumValues({
    "single_choice": Type.SINGLE_CHOICE
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
