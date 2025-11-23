// lib/features/sign_up/data/repos/sign_up_repo_impl.dart

import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/core/constants/api_errors_constants.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/sign_up/data/data_source/sign_up_remote_datasource_contract.dart';
import 'package:exams_app/features/sign_up/data/models/sign_up_request.dart';
import 'package:exams_app/features/sign_up/data/models/sign_up_response.dart';
import 'package:exams_app/features/sign_up/domain/entity/user_entity.dart';
import 'package:exams_app/features/sign_up/domain/repos/sign_up_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignUpRepoContract)
class SignUpRepoImpl implements SignUpRepoContract {
  final SignUpRemoteDatasourceContract remoteDatasource;
  final AppPreferences _appPreferences;

  SignUpRepoImpl(this.remoteDatasource, this._appPreferences);

  @override
  Future<BaseResponse<UserEntity>> signUp(SignUpRequest request) async {
    final response = await remoteDatasource.signUp(request);

    switch (response) {
      case SuccessResponse<SignUpResponse>():
        final signUpData = response.data;
        final userData = signUpData.user;

        if (userData == null || signUpData.token == null) {
          return ErrorResponse<UserEntity>(
            errorMessage: ApiErrorsConstants.userError,
          );
        }

        try {
          await _appPreferences.setToken(signUpData.token!);
          await _appPreferences.setLoggedIn(true);
          await _appPreferences.setUserId(userData.id ?? '');
          await _appPreferences.setUserName(userData.username ?? '');
          await _appPreferences.setUserEmail(userData.email ?? '');
        } catch (e) {
          return ErrorResponse<UserEntity>(
            errorMessage: "${ApiErrorsConstants.userSessionError} $e",
          );
        }

        final userEntity = userData.toDomain();
        return SuccessResponse<UserEntity>(data: userEntity);

      case ErrorResponse<SignUpResponse>():
        return ErrorResponse<UserEntity>(errorMessage: response.errorMessage);
    }
  }
}
