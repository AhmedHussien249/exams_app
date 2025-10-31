import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_request.dart';

abstract class ResetPasswordRepoContract {
  Future<BaseResponse<ResetPasswordEntity>>resetPassword(ResetPasswordRequest request);
}