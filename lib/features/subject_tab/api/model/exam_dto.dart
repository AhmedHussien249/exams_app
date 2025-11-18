import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
part 'exam_dto.g.dart';


ExamDto examDtoFromJson(String str) => ExamDto.fromJson(json.decode(str));

String examDtoToJson(ExamDto data) => json.encode(data.toJson());

@JsonSerializable()
class ExamDto {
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

    ExamDto({
        required this.id,
        required this.title,
        required this.duration,
        required this.subject,
        required this.numberOfQuestions,
        required this.active,
        required this.createdAt,
    });

    factory ExamDto.fromJson(Map<String, dynamic> json) => _$ExamDtoFromJson(json);

    Map<String, dynamic> toJson() => _$ExamDtoToJson(this);
}


extension ExamDtoToDomain on ExamDto {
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