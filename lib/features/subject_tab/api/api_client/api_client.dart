
import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/features/subject_tab/api/model/response/exam_response.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'api_client.g.dart';
@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
factory ApiClient(Dio dio, {String? baseUrl}) = _ApiClient;
@GET(ApiConstants.exams)
  Future<ExamResponse> getAllExams({
    @Query("page") int page = 1,
    @Query("limit") int limit = 20, required int perPage,
  });

  @GET('${ApiConstants.exams}/{id}')
  Future<Exam> getExamById(@Path('id') String id);

  @GET(ApiConstants.examsBySubject)
  Future<ExamResponse> getExamsBySubject(
    @Path('subject') String subject,   {
    @Query("page") int page = 1,
    @Query("limit") int limit = 20,
  });

  @POST(ApiConstants.exams)
  Future<Exam> addExam(@Body() Exam exam);
}