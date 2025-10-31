import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_request.dart';

abstract class VerifiyResetCodeRepoContract {
  Future<BaseResponse<VerifyResetCodeEntity>>verifyResetCode(VerifyResetCodeRequest request);
}