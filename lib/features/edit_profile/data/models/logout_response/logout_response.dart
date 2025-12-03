import 'package:json_annotation/json_annotation.dart';
import 'package:exams_app/features/edit_profile/domain/entities/logout_entity.dart';

part 'logout_response.g.dart';

@JsonSerializable()
class LogoutResponse {
  String? message;

  LogoutResponse({this.message});

  factory LogoutResponse.fromJson(Map<String, dynamic> json) => _$LogoutResponseFromJson(json);
  Map<String, dynamic> toJson() => _$LogoutResponseToJson(this);

  LogoutEntity toDomain() => LogoutEntity(message: message ?? "Success");
}
