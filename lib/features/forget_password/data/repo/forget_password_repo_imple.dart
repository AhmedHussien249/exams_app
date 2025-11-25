// Repository Implementation
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/reset_password_entity.dart';
import 'package:exams_app/features/forget_password/Domain/entities/verifiy_reset_code_entity.dart';
import 'package:exams_app/features/forget_password/Domain/repo/forget_password_repo_contract.dart';
import 'package:exams_app/features/forget_password/data/data_sources/forget_password_remot_data_source_contract.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_response.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/reset_password/reset_password_response.dart';
import 'package:exams_app/features/forget_password/data/models/verify_reset_code/verify_reset_code_request.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ForgetPasswordRepoContract)
class ForgetPasswordRepoImple implements ForgetPasswordRepoContract {
  final ForgetPasswordRemoteDataSourceContract _dataSource;

  ForgetPasswordRepoImple(this._dataSource);

  @override
  Future<BaseResponse<ForgetPasswordEntity>> forgetPassword(
    ForgetPasswordRequest request,
  ) async {
    final response = await _dataSource.forgetPassword(request);

    return switch (response) {
      SuccessResponse<ForgetPasswordResponse>() => SuccessResponse(
        data: response.data.toEntity(),
      ),
      ErrorResponse<ForgetPasswordResponse>() => ErrorResponse(
        errorMessage: response.errorMessage,
      ),
    };
  }

  @override
  Future<BaseResponse<ResetPasswordEntity>> resetPassword(
    ResetPasswordRequest request,
  ) async {
    final response = await _dataSource.resetPassword(request);

    return switch (response) {
      SuccessResponse<ResetPasswordResponse>() => SuccessResponse(
        data: response.data.toEntity(),
      ),
      ErrorResponse<ResetPasswordResponse>() => ErrorResponse(
        errorMessage: response.errorMessage,
      ),
    };
  }

  @override
  Future<BaseResponse<VerifyResetCodeEntity>> verifyResetCode(
    VerifyResetCodeRequest request,
  ) async {
    final response = await _dataSource.verifyResetCode(request);
    return switch (response) {
      SuccessResponse() => SuccessResponse(data: response.data.toEntity()),
      ErrorResponse() => ErrorResponse(errorMessage: response.errorMessage),
    };
  }
}
