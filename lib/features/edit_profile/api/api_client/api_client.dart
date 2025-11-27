import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/features/edit_profile/data/models/chang_password_request/chang_password_request.dart';
import 'package:exams_app/features/edit_profile/data/models/change_password_response/change_password_response.dart';
import 'package:exams_app/features/edit_profile/data/models/user_info_response/user_info_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'api_client.g.dart';

@lazySingleton
@RestApi()
abstract class ApiClient {
  @factoryMethod
  factory ApiClient(Dio dio) = _ApiClient;
  @GET(ApiConstants.getLoggedUserInfo)
  Future<UserInfoResponse> getLoggedUserInfo();
  @PATCH(ApiConstants.changePassword)
  Future<ChangePasswordResponse> changePassword(@Body() ChangePasswordRequest request);
}
