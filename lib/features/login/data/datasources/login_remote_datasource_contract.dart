import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/login/data/models/login_request.dart';
import 'package:exams_app/features/login/data/models/login_response.dart';

abstract class LoginRemoteDatasourceContract {
  Future<BaseResponse<LoginResponse>> login(LoginRequest request);
}
