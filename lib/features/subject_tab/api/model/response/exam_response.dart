// To parse this JSON data, do
//
//     final examResponse = examResponseFromJson(jsonString);
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart'; 
import 'package:exams_app/features/subject_tab/api/model/pagination.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'exam_response.g.dart';

ExamResponse examResponseFromJson(String str) => ExamResponse.fromJson(json.decode(str));

String examResponseToJson(ExamResponse data) => json.encode(data.toJson());

@JsonSerializable()
class ExamResponse {
    @JsonKey(name: "message")
    String message;
    @JsonKey(name: "metadata")
    Pagination pagination;
    @JsonKey(name: "exams")
    List<Exam> exams;

    ExamResponse({
        required this.message,
        required this.pagination,
        required this.exams,
    });

    factory ExamResponse.fromJson(Map<String, dynamic> json) => _$ExamResponseFromJson(json);

    Map<String, dynamic> toJson() => _$ExamResponseToJson(this);
}

@JsonSerializable()
class Exam {
    @JsonKey(name: "_id")
    String id;
    @JsonKey(name: "title")
    String title;
    @JsonKey(name: "duration")
    int duration;
    @JsonKey(name: "subject")
    String subject;
    @JsonKey(name: "numberOfQuestions")
    int numberOfQuestions;
    @JsonKey(name: "active")
    bool active;
    @JsonKey(name: "createdAt")
    DateTime createdAt;

    Exam({
        required this.id,
        required this.title,
        required this.duration,
        required this.subject,
        required this.numberOfQuestions,
        required this.active,
        required this.createdAt,
    });

    factory Exam.fromJson(Map<String, dynamic> json) => _$ExamFromJson(json);

    Map<String, dynamic> toJson() => _$ExamToJson(this);}
    extension ExamToDomain on Exam {
  ExamEntity toExam() {
    return ExamEntity(
      id: id,
      title: title,
      duration: duration,
      subject: subject,
      numberOfQuestions: numberOfQuestions,
      isActive: active,
      createdAt: createdAt, date: DateTime.now(),
    );
  }
}

