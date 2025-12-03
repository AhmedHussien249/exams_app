import 'package:dio/dio.dart';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/handle_error/handle_error.dart'; // تأكد من مسار ملف ErrorHandler
import 'package:exams_app/features/edit_profile/api/api_client/api_client.dart';
import 'package:exams_app/features/edit_profile/data/models/logout_response/logout_response.dart';
import 'package:injectable/injectable.dart';

abstract class LogoutRemoteDataSource {
  Future<BaseResponse<LogoutResponse>> logout();
}

@Injectable(as: LogoutRemoteDataSource)
class LogoutRemoteDataSourceImpl implements LogoutRemoteDataSource {
  final ApiClient _apiClient;
  LogoutRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<LogoutResponse>> logout() async {
    try {
      final response = await _apiClient.logout();
      return SuccessResponse(data: response);
    } on DioException catch (e) {
      return ErrorResponse(errorMessage: ErrorHandler.handleError(e));
    } catch (e) {
      return ErrorResponse(errorMessage: ErrorHandler.handleError(e));
    }
  }
}
