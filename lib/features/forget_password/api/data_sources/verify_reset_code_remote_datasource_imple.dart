import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/forget_password/api/api_client/api_client.dart';
import 'package:exams_app/features/forget_password/data/data_sources/verify_reset_code_remote_datasource_contract.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_request.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_response.dart';

 class VerifyResetCodeRemoteDatasourceImple implements VerifyResetCodeRemoteDatasourceContract{
  final ApiClient _apiClient;

  VerifyResetCodeRemoteDatasourceImple(this._apiClient);
  @override
  Future<BaseResponse<VerifyResetCodeResponse>> verifyResetCode(VerifyResetCodeRequest request) async{
  try {
      final response = await _apiClient.verifyResetCode(request);
      return SuccessResponse(data: response);
    } catch (e) {
      return ErrorResponse(errorMessage: ErrorHandler.handleError(e));
    }
  }
  
}