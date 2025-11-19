// exams_request.dart
import 'package:json_annotation/json_annotation.dart';

part 'exams_request.g.dart';

// 1. Add Exam Request
@JsonSerializable()
class AddExamRequest {
  @JsonKey(name: "title")
  final String title;
  
  @JsonKey(name: "duration")
  final int duration;
  
  @JsonKey(name: "subject")
  final String subject;
  
  @JsonKey(name: "numberOfQuestions")
  final int numberOfQuestions;

  AddExamRequest({
    required this.title,
    required this.duration,
    required this.subject,
    required this.numberOfQuestions,
  });

  factory AddExamRequest.fromJson(Map<String, dynamic> json) =>
      _$AddExamRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AddExamRequestToJson(this);
}

// 2. Get All Exams Request
@JsonSerializable()
class GetAllExamsRequest {
  @JsonKey(name: "page")
  final int page;
  
  @JsonKey(name: "limit")
  final int limit;

  GetAllExamsRequest({
    this.page = 1,
    this.limit = 20,
  });

  factory GetAllExamsRequest.fromJson(Map<String, dynamic> json) =>
      _$GetAllExamsRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllExamsRequestToJson(this);
}

// 3. Get Exams By Subject Request
@JsonSerializable()
class GetExamsBySubjectRequest {
  @JsonKey(name: "subject")
  final String subject;
  
  @JsonKey(name: "page")
  final int page;
  
  @JsonKey(name: "limit")
  final int limit;

  GetExamsBySubjectRequest({
    required this.subject,
    this.page = 1,
    this.limit = 20,
  });

  factory GetExamsBySubjectRequest.fromJson(Map<String, dynamic> json) =>
      _$GetExamsBySubjectRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetExamsBySubjectRequestToJson(this);
}

// 4. Get Exam By ID Request
@JsonSerializable()
class GetExamByIdRequest {
  @JsonKey(name: "id")
  final String id;

  GetExamByIdRequest({
    required this.id,
  });

  factory GetExamByIdRequest.fromJson(Map<String, dynamic> json) =>
      _$GetExamByIdRequestFromJson(json);

  Map<String, dynamic> toJson() => _$GetExamByIdRequestToJson(this);
}