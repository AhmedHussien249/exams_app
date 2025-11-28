import 'package:dio/dio.dart';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/edit_profile/api/api_client/api_client.dart';
import 'package:exams_app/features/edit_profile/data/data_source/update_profile_remote_data_source_contract.dart';
import 'package:exams_app/features/edit_profile/data/models/update_profile_request/update_profile_request.dart';
import 'package:exams_app/features/edit_profile/data/models/update_profile_response/update_profile_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: UpdateProfileRemoteDataSourceContract)
class UpdateProfileRemoteDataSourceImple
    implements UpdateProfileRemoteDataSourceContract {
  final ApiClient _apiClient;

  UpdateProfileRemoteDataSourceImple(this._apiClient);

  @override
  Future<BaseResponse<UpdateProfileResponse>> updateProfile(
    UpdateProfileRequest request,
  ) async {
    try {
      final response = await _apiClient.updateProfile(request);
      return SuccessResponse(data: response);
    } on DioException catch (e) {
      return ErrorResponse(errorMessage: ErrorHandler.handleError(e));
    } catch (e) {
      return ErrorResponse(errorMessage: "Unexpected error occurred");
    }
  }
}
