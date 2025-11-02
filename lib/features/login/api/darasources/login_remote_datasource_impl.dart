import 'dart:io';

import 'package:dio/dio.dart';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/constants/api_errors_constants';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/login/api/api_client/login_api_service.dart';
import 'package:exams_app/features/login/data/datasources/login_remote_datasource_contract.dart';
import 'package:exams_app/features/login/data/models/login_request.dart';
import 'package:exams_app/features/login/data/models/login_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LoginRemoteDatasourceContract)
class LoginRemoteDatasourceImpl implements LoginRemoteDatasourceContract {
  final LoginApiClient loginApiClient;

  LoginRemoteDatasourceImpl(this.loginApiClient);

  @override
  @override
  Future<BaseResponse<LoginResponse>> login(LoginRequest request) async {
    try {
      final response = await loginApiClient.login(request);

      if (response.token != null && response.user != null) {
        return SuccessResponse<LoginResponse>(data: response);
      }

      return ErrorResponse<LoginResponse>(
        errorMessage: response.message ?? ApiErrorsConstants.unknownError,
      );
    } on DioException catch (dioError) {
      if (dioError.response?.data != null &&
          dioError.response!.data is Map<String, dynamic>) {
        final Map<String, dynamic> errorData = dioError.response!.data;

        if (errorData.containsKey('message')) {
          return ErrorResponse<LoginResponse>(
            errorMessage: errorData['message'],
          );
        }
      }

      final message = ErrorHandler.handleError(dioError);
      return ErrorResponse<LoginResponse>(errorMessage: message);
    } on SocketException {
      return ErrorResponse<LoginResponse>(
        errorMessage: ApiErrorsConstants.noInternetError,
      );
    } catch (e) {
      return ErrorResponse<LoginResponse>(
        errorMessage: ApiErrorsConstants.defaultError,
      );
    }
  }
}
