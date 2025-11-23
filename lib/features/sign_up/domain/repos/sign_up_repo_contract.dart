import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/sign_up/data/models/sign_up_request.dart';
import 'package:exams_app/features/sign_up/domain/entity/user_entity.dart';

abstract class SignUpRepoContract {
  Future<BaseResponse<UserEntity>> signUp(SignUpRequest request);
}
