import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/forget_password/api/api_client/api_client.dart';
import 'package:exams_app/features/forget_password/data/data_sources/forget_password_remot_data_source_contract.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_response.dart';

class ForgetPasswordRemoteDatasourceImple implements ForgetPasswordRemoteDataSourceContract {
  final ApiClient _apiClient;

  ForgetPasswordRemoteDatasourceImple(this._apiClient);

  @override
  Future<BaseResponse<ForgetPasswordResponse>> forgetPassword(ForgetPasswordRequest request) async {
    try {
      final response = await _apiClient.forgetPassword(request);
      return SuccessResponse(data: response);
    } catch (e) {
      return ErrorResponse(errorMessage: ErrorHandler.handleError(e));
    }
  }
}