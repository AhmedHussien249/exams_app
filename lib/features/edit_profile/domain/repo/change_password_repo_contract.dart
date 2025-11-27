import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/models/chang_password_request/chang_password_request.dart';
import 'package:exams_app/features/edit_profile/domain/entities/change_password_entity.dart';

abstract class ChangePasswordRepoContract {
  Future<BaseResponse<ChangePasswordEntity>> changePassword(ChangePasswordRequest request);
}