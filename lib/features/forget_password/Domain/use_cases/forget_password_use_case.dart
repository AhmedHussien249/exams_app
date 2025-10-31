import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/repo/forget_password_repo_contract.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_request.dart';

class ForgetPasswordUseCase {
final ForgetPasswordRepoContract _forgetPasswordRepoContract;

  ForgetPasswordUseCase(this._forgetPasswordRepoContract);
Future<BaseResponse<ForgetPasswordEntity>>call(String email)
{
    final request = ForgetPasswordRequest(email: email);
    return _forgetPasswordRepoContract.forgetPassword(request);
}

   }
