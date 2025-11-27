import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/api/api_client/api_client.dart';
import 'package:exams_app/features/edit_profile/data/data_source/user_info_remote_data_source_contract.dart';
import 'package:exams_app/features/edit_profile/data/models/user_info_response/user.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: UserInfoRemoteDataSource)
class UserInfoRemoteDataSourceImple implements UserInfoRemoteDataSource {
  final ApiClient _apiClient;
  UserInfoRemoteDataSourceImple(this._apiClient);
  
  @override
  Future<BaseResponse<User>> getLoggedUserInfo() async {
    try {
      final response = await _apiClient.getLoggedUserInfo();
      
     
      if (response.user == null) {
        return ErrorResponse(
          errorMessage: 'User data not found'
        );
      }
      
      return SuccessResponse(data: response.user!);
      
    } on Exception catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }
}