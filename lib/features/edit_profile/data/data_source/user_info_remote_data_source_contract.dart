import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/models/user_info_response/user.dart';

abstract class UserInfoRemoteDataSource {
  Future<BaseResponse<User>> getLoggedUserInfo();
}
