// data/models/verify_reset_code_response.dart

import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';

class VerifyResetCodeResponse {
  final String? status;

  VerifyResetCodeResponse({this.status});

  factory VerifyResetCodeResponse.fromJson(Map<String, dynamic> json) =>
      VerifyResetCodeResponse(
        status: json['status'] as String?,
      );
       VerifyResetCodeEntity toEntity() {
    return VerifyResetCodeEntity(
      status: status ?? 'success',
    );
  }
}