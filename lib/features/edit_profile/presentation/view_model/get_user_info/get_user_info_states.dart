import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/edit_profile/domain/entities/user_info_entity.dart';

class GetUserInfoStates {
  BaseState<UserInfoEntity>? getUserInfo;
  GetUserInfoStates({this.getUserInfo});
  GetUserInfoStates copyWith({BaseState<UserInfoEntity>? getUserInfo}) {
    return GetUserInfoStates(getUserInfo: getUserInfo ?? this.getUserInfo);
  }
}
