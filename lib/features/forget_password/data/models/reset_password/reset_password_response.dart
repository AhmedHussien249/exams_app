
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';

class ResetPasswordResponse {
  final String? token;
  final String? message;

  ResetPasswordResponse({
    this.token,
    this.message,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) =>
      ResetPasswordResponse(
        token: json['token'] as String?,
        message: json['message'] as String?,
      );
       ResetPasswordEntity toEntity() {
    return ResetPasswordEntity(
      token: token ?? '',
      message: message ?? '',
    );
  }
}