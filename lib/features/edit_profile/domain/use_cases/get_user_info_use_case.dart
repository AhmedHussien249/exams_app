import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/domain/entities/user_info_entity.dart';
import 'package:exams_app/features/edit_profile/domain/repo/get_user_info_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetUserInfoUseCase {
  final GetUserInfoRepoContract _getUserInfoRepoContract;

  GetUserInfoUseCase(this._getUserInfoRepoContract);
  Future<BaseResponse<UserInfoEntity>> call() {
    return _getUserInfoRepoContract.getUserInfo();
  }
}
