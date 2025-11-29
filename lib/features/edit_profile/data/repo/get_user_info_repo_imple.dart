import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/data_source/user_info_remote_data_source_contract.dart';
import 'package:exams_app/features/edit_profile/data/models/user_info_response/user.dart';
import 'package:exams_app/features/edit_profile/domain/entities/user_info_entity.dart';
import 'package:exams_app/features/edit_profile/domain/repo/get_user_info_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: GetUserInfoRepoContract)
class GetUserInfoRepoImple implements GetUserInfoRepoContract {
  final UserInfoRemoteDataSource _infoRemoteDataSource;

  GetUserInfoRepoImple(this._infoRemoteDataSource);
  @override
  Future<BaseResponse<UserInfoEntity>> getUserInfo() async {
    final response = await _infoRemoteDataSource.getLoggedUserInfo();
    return switch (response) {
      SuccessResponse<User>() => SuccessResponse(
        data: response.data.toDomain(),
      ),
      ErrorResponse<User>() => ErrorResponse(
        errorMessage: response.errorMessage,
      ),
    };
  }
}
