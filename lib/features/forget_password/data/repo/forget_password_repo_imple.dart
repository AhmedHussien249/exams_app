// Repository Implementation
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/repo/forget_password_repo_contract.dart';
import 'package:exams_app/features/forget_password/data/data_sources/forget_password_remot_data_source_contract.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_response.dart';

class ForgetPasswordRepoImple implements ForgetPasswordRepoContract {
  final ForgetPasswordRemoteDataSourceContract _dataSource;

  ForgetPasswordRepoImple(this._dataSource);

  @override
  Future<BaseResponse<ForgetPasswordEntity>> forgetPassword(
    ForgetPasswordRequest request
  ) async {
    final response = await _dataSource.forgetPassword(request);
    
    return switch (response) {
      SuccessResponse<ForgetPasswordResponse>() => 
        SuccessResponse(data: response.data.toEntity()),
      ErrorResponse<ForgetPasswordResponse>() => 
        ErrorResponse(errorMessage: response.errorMessage),
    };
  }
}