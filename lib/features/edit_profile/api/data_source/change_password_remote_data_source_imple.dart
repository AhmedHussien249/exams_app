import 'package:dio/dio.dart';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/edit_profile/api/api_client/api_client.dart';
import 'package:exams_app/features/edit_profile/data/data_source/change_password_remote_data_source_contract.dart';
import 'package:exams_app/features/edit_profile/data/models/chang_password_request/chang_password_request.dart';
import 'package:exams_app/features/edit_profile/data/models/change_password_response/change_password_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ChangePasswordRemoteDataSourceContract)
class ChangePasswordRemoteDataSourceImple
    implements ChangePasswordRemoteDataSourceContract {
  final ApiClient _apiClient;

  ChangePasswordRemoteDataSourceImple(this._apiClient);
  @override
  Future<BaseResponse<ChangePasswordResponse>> changePassword(ChangePasswordRequest request) async {
    try {
      final response = await _apiClient.changePassword(request);
      return SuccessResponse(data:response);
    } on DioException catch (e) {
      return ErrorResponse(errorMessage: ErrorHandler.handleError(e));
    } catch (e) {
      return ErrorResponse(errorMessage: "Unexpected error occurred");
    }
  } 
}
