import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/forget_password/api/api_client/api_client.dart';
import 'package:exams_app/features/forget_password/data/data_sources/reset_password_remote_data_source_contract.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_response.dart';

class ResetPasswordRemoteDatasourceImple implements ResetPasswordRemoteDataSourceContract {
  final ApiClient _apiClient;

  ResetPasswordRemoteDatasourceImple(this._apiClient);
  @override
  Future<BaseResponse<ResetPasswordResponse>> resetPassword(ResetPasswordRequest request)async {
   try {
  final response =await _apiClient.resetPassword(request);
  return SuccessResponse(data: response);
} catch (e) {
   return ErrorResponse(errorMessage: ErrorHandler.handleError(e));
}

  }
}