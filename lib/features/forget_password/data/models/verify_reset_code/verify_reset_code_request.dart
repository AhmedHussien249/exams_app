// data/models/verify_reset_code_request.dart

class VerifyResetCodeRequest {
  final String resetCode;
  final String email;

  VerifyResetCodeRequest({required this.resetCode, required this.email});

  Map<String, dynamic> toJson() => {'resetCode': resetCode, 'email': email};
}
