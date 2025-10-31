import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';

class ForgetPasswordResponse {
  final String? message;
  final String? info;

  ForgetPasswordResponse({
    this.message,
    this.info,
  });

  factory ForgetPasswordResponse.fromJson(Map<String, dynamic> json) =>
      ForgetPasswordResponse(
        message: json['message'] as String?,
        info: json['info'] as String?,
      );
      ForgetPasswordEntity toEntity() {
    return ForgetPasswordEntity(
      message: message ?? '',
      info: info,
    );
  }
}