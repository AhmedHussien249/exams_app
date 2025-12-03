import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/data/models/logout_response/logout_response.dart';

abstract class LogoutRemoteDataSource {
  Future<BaseResponse<LogoutResponse>> logout();
}
