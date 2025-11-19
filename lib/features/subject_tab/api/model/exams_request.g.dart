// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exams_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddExamRequest _$AddExamRequestFromJson(Map<String, dynamic> json) =>
    AddExamRequest(
      title: json['title'] as String,
      duration: (json['duration'] as num).toInt(),
      subject: json['subject'] as String,
      numberOfQuestions: (json['numberOfQuestions'] as num).toInt(),
    );

Map<String, dynamic> _$AddExamRequestToJson(AddExamRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'duration': instance.duration,
      'subject': instance.subject,
      'numberOfQuestions': instance.numberOfQuestions,
    };

GetAllExamsRequest _$GetAllExamsRequestFromJson(Map<String, dynamic> json) =>
    GetAllExamsRequest(
      page: (json['page'] as num?)?.toInt() ?? 1,
      limit: (json['limit'] as num?)?.toInt() ?? 20,
    );

Map<String, dynamic> _$GetAllExamsRequestToJson(GetAllExamsRequest instance) =>
    <String, dynamic>{'page': instance.page, 'limit': instance.limit};

GetExamsBySubjectRequest _$GetExamsBySubjectRequestFromJson(
  Map<String, dynamic> json,
) => GetExamsBySubjectRequest(
  subject: json['subject'] as String,
  page: (json['page'] as num?)?.toInt() ?? 1,
  limit: (json['limit'] as num?)?.toInt() ?? 20,
);

Map<String, dynamic> _$GetExamsBySubjectRequestToJson(
  GetExamsBySubjectRequest instance,
) => <String, dynamic>{
  'subject': instance.subject,
  'page': instance.page,
  'limit': instance.limit,
};

GetExamByIdRequest _$GetExamByIdRequestFromJson(Map<String, dynamic> json) =>
    GetExamByIdRequest(id: json['id'] as String);

Map<String, dynamic> _$GetExamByIdRequestToJson(GetExamByIdRequest instance) =>
    <String, dynamic>{'id': instance.id};
