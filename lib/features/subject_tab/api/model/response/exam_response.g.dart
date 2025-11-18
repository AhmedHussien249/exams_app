// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExamResponse _$ExamResponseFromJson(Map<String, dynamic> json) => ExamResponse(
  message: json['message'] as String,
  pagination: Pagination.fromJson(json['metadata'] as Map<String, dynamic>),
  exams: (json['exams'] as List<dynamic>)
      .map((e) => Exam.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ExamResponseToJson(ExamResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'metadata': instance.pagination,
      'exams': instance.exams,
    };

Exam _$ExamFromJson(Map<String, dynamic> json) => Exam(
  id: json['_id'] as String,
  title: json['title'] as String,
  duration: (json['duration'] as num).toInt(),
  subject: json['subject'] as String,
  numberOfQuestions: (json['numberOfQuestions'] as num).toInt(),
  active: json['active'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$ExamToJson(Exam instance) => <String, dynamic>{
  '_id': instance.id,
  'title': instance.title,
  'duration': instance.duration,
  'subject': instance.subject,
  'numberOfQuestions': instance.numberOfQuestions,
  'active': instance.active,
  'createdAt': instance.createdAt.toIso8601String(),
};
