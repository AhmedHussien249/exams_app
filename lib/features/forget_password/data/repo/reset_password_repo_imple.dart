import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/repo/reset_password_repo_contract.dart';
import 'package:exams_app/features/forget_password/data/data_sources/reset_password_remote_data_source_contract.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_response.dart';
 class ResetPasswordRepoImple implements ResetPasswordRepoContract {
  final ResetPasswordRemoteDataSourceContract _resetPasswordRemoteDataSourceContract;

  ResetPasswordRepoImple(this._resetPasswordRemoteDataSourceContract);
  @override
  Future<BaseResponse<ResetPasswordEntity>> resetPassword(ResetPasswordRequest request)
 async {
     final response = await _resetPasswordRemoteDataSourceContract.resetPassword(request);
    
    return switch (response) {
      SuccessResponse<ResetPasswordResponse>() => 
        SuccessResponse(data: response.data.toEntity()),
      ErrorResponse<ResetPasswordResponse>() => 
        ErrorResponse(errorMessage: response.errorMessage),
    };
    
  }
}