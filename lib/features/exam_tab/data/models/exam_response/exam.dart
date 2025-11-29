import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'exam.g.dart';

@JsonSerializable()
class Exam {
  @JsonKey(name: '_id')
  String? id;
  String? title;
  num? duration;
  String? subject;
  num? numberOfQuestions;
  bool? active;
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
  ExamEntity toDomain() => ExamEntity(
    title: title ?? '',
    duration: duration ?? 0,
    numberOfQuestions: numberOfQuestions ?? 0,
    id: id ?? "",
  );
}
