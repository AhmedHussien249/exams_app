import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/domain/entities/logout_entity.dart';

abstract class LogoutRepoContract {
  Future<BaseResponse<LogoutEntity>> logout();
}
