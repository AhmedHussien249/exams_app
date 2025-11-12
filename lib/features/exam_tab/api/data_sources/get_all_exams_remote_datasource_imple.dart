import 'package:dio/dio.dart';
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/handle_error/handle_error.dart';
import 'package:exams_app/features/exam_tab/data/data_sources/get_all_exams_remote_datasource_contract.dart';
import 'package:exams_app/features/exam_tab/data/models/exam_response/exam.dart';
import 'package:exams_app/features/exam_tab/api/api_client/api_client.dart';
import 'package:injectable/injectable.dart';
@Injectable(as: GetAllExamsRemoteDataSourceContract)
class GetAllExamsRemoteDataSourceImple implements GetAllExamsRemoteDataSourceContract {
  final ApiClient _apiClient;
  GetAllExamsRemoteDataSourceImple(this._apiClient);

  @override
  Future<BaseResponse<List<Exam>>> getAllExams(String token)async {
    try {
      final response = await _apiClient.getAllExams(token);
      List<Exam> exams = response.exams ?? [];
  return SuccessResponse(data:  exams);
    }on DioException catch (e) {
      return ErrorResponse(errorMessage: ErrorHandler.handleError(e));
    } catch (e) {
      return ErrorResponse(errorMessage: "Unexpected error occurred");
    }
  
 
}
}