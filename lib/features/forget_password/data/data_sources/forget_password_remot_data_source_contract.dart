import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_request.dart';
import 'package:exams_app/features/forget_password/data/models/forget_password/forget_password_response.dart';

abstract class ForgetPasswordRemoteDataSourceContract {
  Future<BaseResponse<ForgetPasswordResponse>> forgetPassword(ForgetPasswordRequest request);
}