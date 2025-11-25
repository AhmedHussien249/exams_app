import 'package:json_annotation/json_annotation.dart';

import 'exam.dart';
import 'metadata.dart';

part 'exam_response.g.dart';

@JsonSerializable()
class ExamResponse {
  String? message;
  Metadata? metadata;
  List<Exam>? exams;

  ExamResponse({this.message, this.metadata, this.exams});

  factory ExamResponse.fromJson(Map<String, dynamic> json) {
    return _$ExamResponseFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ExamResponseToJson(this);
}
