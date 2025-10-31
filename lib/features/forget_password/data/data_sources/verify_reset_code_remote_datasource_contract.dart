import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_request.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_response.dart';

abstract class VerifyResetCodeRemoteDatasourceContract {
  Future<BaseResponse<VerifyResetCodeResponse>>verifyResetCode(VerifyResetCodeRequest request);
}