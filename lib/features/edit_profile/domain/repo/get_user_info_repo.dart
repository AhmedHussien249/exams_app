import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/domain/entities/user_info_entity.dart';

abstract class GetUserInfoRepoContract {
  Future<BaseResponse<UserInfoEntity>> getUserInfo();
}
