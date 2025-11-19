import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/features/subject_tab/api/model/exam_dto.dart';
import 'package:exams_app/features/subject_tab/api/model/exam_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@lazySingleton
@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
  @factoryMethod
  factory ApiClient(Dio dio, {String? baseUrl}) = _ApiClient;

  @GET(ApiConstants.exams)
  Future<List< ExamResponse>> getAllExams({
    @Query("page") int page = 1,
    @Query("limit") int limit = 20,
  });

  @GET('${ApiConstants.exams}/{id}')
  Future<List< ExamDto>> getExamById(@Path('id') String id);

  @GET('${ApiConstants.examsBySubject}/{subject}')
  Future<List< ExamResponse>> getExamsBySubject(
    @Path('subject') String subject, {
    @Query("page") int page = 1,
    @Query("limit") int limit = 20,
  });

  @POST(ApiConstants.exams)
  Future<List< ExamDto>> addExam(@Body() ExamDto exam);
}