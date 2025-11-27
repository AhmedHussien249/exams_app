import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';
import 'package:exams_app/features/forget_password/Domain/repo/forget_password_repo_contract.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_request.dart';
import 'package:injectable/injectable.dart';

@injectable
class ForgetPasswordUseCase {
  final ForgetPasswordRepoContract _forgetPasswordRepoContract;

  ForgetPasswordUseCase(this._forgetPasswordRepoContract);
  Future<BaseResponse<ForgetPasswordEntity>> callForgetPassword(String email) {
    final request = ForgetPasswordRequest(email: email);
    return _forgetPasswordRepoContract.forgetPassword(request);
  }

  Future<BaseResponse<ResetPasswordEntity>> callResetPassword(
    String email,
    String newPassword,
  ) {
    final request = ResetPasswordRequest(
      email: email,
      newPassword: newPassword,
    );
    return _forgetPasswordRepoContract.resetPassword(request);
  }

  Future<BaseResponse<VerifyResetCodeEntity>> callVerifyResetCode(
    String email,
    String resetCode,
  ) {
    final request = VerifyResetCodeRequest(resetCode: resetCode, email: email);
    return _forgetPasswordRepoContract.verifyResetCode(request);
  }
}
