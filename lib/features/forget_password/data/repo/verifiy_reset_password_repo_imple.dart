import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';
import 'package:exams_app/features/forget_password/Domain/repo/verifiy_reset_code_repo_contract.dart';
import 'package:exams_app/features/forget_password/data/data_sources/verify_reset_code_remote_datasource_contract.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_request.dart';

class VerifiyResetPasswordRepoImple  implements VerifiyResetCodeRepoContract{
      final VerifyResetCodeRemoteDatasourceContract _resetCodeRemoteDatasourceContract;

  VerifiyResetPasswordRepoImple(this._resetCodeRemoteDatasourceContract);

  @override
  Future<BaseResponse<VerifyResetCodeEntity>> verifyResetCode(VerifyResetCodeRequest request)async {
    final response=await _resetCodeRemoteDatasourceContract.verifyResetCode(request);
     return switch (response) {
      SuccessResponse() => SuccessResponse(data: response.data.toEntity()),
      ErrorResponse() => ErrorResponse(errorMessage: response.errorMessage),
    };
    
  }
}