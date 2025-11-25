import 'dart:io';

import 'package:dio/dio.dart';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/constants/api_errors_constants.dart';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/sign_up/api/api_client/sign_up_api_client.dart';
import 'package:exams_app/features/sign_up/data/data_source/sign_up_remote_datasource_contract.dart';
import 'package:exams_app/features/sign_up/data/models/sign_up_request.dart';
import 'package:exams_app/features/sign_up/data/models/sign_up_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SignUpRemoteDatasourceContract)
class SignUpRemoteDatasourceImpl implements SignUpRemoteDatasourceContract {
  final SignUpApiClient signUpApiClient;

  SignUpRemoteDatasourceImpl(this.signUpApiClient);

  @override
  Future<BaseResponse<SignUpResponse>> signUp(SignUpRequest request) async {
    try {
      final response = await signUpApiClient.signUp(request);

      if (response.token != null && response.user != null) {
        return SuccessResponse<SignUpResponse>(data: response);
      }

      return ErrorResponse<SignUpResponse>(
        errorMessage: response.message ?? ApiErrorsConstants.unknownError,
      );
    } on DioException catch (dioError) {
      final message = ErrorHandler.handleError(dioError);
      return ErrorResponse<SignUpResponse>(errorMessage: message);
    } on SocketException {
      return ErrorResponse<SignUpResponse>(
        errorMessage: ApiErrorsConstants.noInternetError,
      );
    } catch (e) {
      return ErrorResponse<SignUpResponse>(
        errorMessage: ApiErrorsConstants.defaultError,
      );
    }
  }
}
