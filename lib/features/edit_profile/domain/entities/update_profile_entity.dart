import 'package:exams_app/features/edit_profile/domain/entities/user_info_entity.dart';

class UpdateProfileEntity {
  final String message;
  final UserInfoEntity? userInfo;

  UpdateProfileEntity({required this.message, this.userInfo});
}
