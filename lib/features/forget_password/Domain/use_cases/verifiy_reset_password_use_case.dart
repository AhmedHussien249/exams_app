import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';
import 'package:exams_app/features/forget_password/Domain/repo/verifiy_reset_code_repo_contract.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_request.dart';

class VerifiyResetCodeUseCase {
  final VerifiyResetCodeRepoContract _verifiyResetCodeRepoContract;

  VerifiyResetCodeUseCase(this._verifiyResetCodeRepoContract);
  Future<BaseResponse<VerifyResetCodeEntity>>call(String resetCode)
  {
    final request= VerifyResetCodeRequest(resetCode: resetCode);
    return _verifiyResetCodeRepoContract.verifyResetCode(request);

  }
}