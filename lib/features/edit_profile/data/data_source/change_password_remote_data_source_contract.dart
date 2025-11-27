import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/models/chang_password_request/chang_password_request.dart';
import 'package:exams_app/features/edit_profile/data/models/change_password_response/change_password_response.dart';

abstract class ChangePasswordRemoteDataSourceContract {
  Future<BaseResponse<ChangePasswordResponse>> changePassword(ChangePasswordRequest request);
}
