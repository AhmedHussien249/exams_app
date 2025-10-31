import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/Domain/entities/forget_password_entity.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_request.dart';

abstract class ForgetPasswordRepoContract {
 Future<BaseResponse<ForgetPasswordEntity>> forgetPassword(ForgetPasswordRequest request);

}