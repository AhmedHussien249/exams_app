import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_response.dart';

abstract class ResetPasswordRemoteDataSourceContract {
  Future<BaseResponse<ResetPasswordResponse>>resetPassword(ResetPasswordRequest request);
}