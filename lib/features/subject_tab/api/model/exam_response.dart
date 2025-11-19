
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exam_response.g.dart';
@JsonSerializable()
class ExamResponse {
  @JsonKey(name: "_id")
  final String id;
  
  @JsonKey(name: "title")
  final String title;
  
  @JsonKey(name: "duration")
  final int duration;
  
  @JsonKey(name: "subject")
  final String subject;
  
  @JsonKey(name: "numberOfQuestions")
  final int numberOfQuestions;
  
  @JsonKey(name: "active")
  final bool active;
  
  @JsonKey(name: "createdAt")
  final DateTime createdAt;

  ExamResponse({
    required this.id,
    required this.title,
    required this.duration,
    required this.subject,
    required this.numberOfQuestions,
    required this.active,
    required this.createdAt,
  });

  factory ExamResponse.fromJson(Map<String, dynamic> json) =>
      _$ExamResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ExamResponseToJson(this);
   ExamEntity toExam() {
    return ExamEntity(
      id: id,
      title: title,
      duration: duration,
      subject: subject,
      numberOfQuestions: numberOfQuestions,
      isActive: active,
       date: DateTime.now(),
    );
  }
}