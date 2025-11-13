
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/constants/api_errors_constants';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/questions/api/api_client/questions_api_client.dart';
import 'package:exams_app/features/questions/data/data_source/questions_remote_datasource_contract.dart';
import 'package:exams_app/features/questions/data/models/questions_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: QuestionsRemoteDataSourceContract)
class QuestionsRemoteDataSourceImpl
    implements QuestionsRemoteDataSourceContract {
  final QuestionsApiClient _apiClient;

  QuestionsRemoteDataSourceImpl(this._apiClient);

  @override
  Future<BaseResponse<QuestionsResponse>> getQuestions({
    required String examId,
    required String token,
  }) async {
    try {
      final response = await _apiClient.getQuestions(token, examId);

      if (response.questions != null && response.questions!.isNotEmpty) {
        return SuccessResponse<QuestionsResponse>(data: response);
      }

      return ErrorResponse<QuestionsResponse>(
        errorMessage: response.message ?? ApiErrorsConstants.unknownError,
      );
    } on DioException catch (dioError) {
      final message = ErrorHandler.handleError(dioError);
      return ErrorResponse<QuestionsResponse>(errorMessage: message);
    } on SocketException {
      return ErrorResponse<QuestionsResponse>(
        errorMessage: ApiErrorsConstants.noInternetError,
      );
    } catch (e) {
      return ErrorResponse<QuestionsResponse>(
        errorMessage: ApiErrorsConstants.defaultError,
      );
    }
  }
}
