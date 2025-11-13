import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/constants/api_errors_constants.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/login/data/datasources/login_remote_datasource_contract.dart';
import 'package:exams_app/features/login/data/models/login_request.dart';
import 'package:exams_app/features/login/data/models/login_response.dart';
import 'package:exams_app/features/login/domain/entity/user_entity.dart';
import 'package:exams_app/features/login/domain/repos/login_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LoginRepoContract)
class LoginRepoImpl implements LoginRepoContract {
  final LoginRemoteDatasourceContract remoteDatasource;
  final AppPreferences _appPreferences;

  LoginRepoImpl(this.remoteDatasource, this._appPreferences);

  @override
  Future<BaseResponse<UserEntity>> login(LoginRequest request) async {
    final response = await remoteDatasource.login(request);

    switch (response) {
      case SuccessResponse<LoginResponse>():
        final loginData = response.data;
        final userData = loginData.user;

        if (userData == null || loginData.token == null) {
          return ErrorResponse<UserEntity>(
            errorMessage: ApiErrorsConstants.userError,
          );
        }

        try {
          await _appPreferences.setToken(loginData.token!);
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

      case ErrorResponse<LoginResponse>():
        return ErrorResponse<UserEntity>(errorMessage: response.errorMessage);
    }
  }
}
