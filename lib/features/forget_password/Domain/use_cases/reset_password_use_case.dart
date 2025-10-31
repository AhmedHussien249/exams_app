import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/repo/reset_password_repo_contract.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_request.dart';

class ResetPasswordUseCase {
  final ResetPasswordRepoContract _resetPasswordRepoContract;

  ResetPasswordUseCase(this._resetPasswordRepoContract);
  Future<BaseResponse<ResetPasswordEntity>>call(String email,String newPassword)
  {
    final request = ResetPasswordRequest(email: email, newPassword: newPassword);
    return _resetPasswordRepoContract.resetPassword(request);


  }
}