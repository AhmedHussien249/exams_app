import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/features/subject_tab/data/model/exam_dto.dart';
import 'package:exams_app/features/subject_tab/data/model/exam_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@lazySingleton
@RestApi()
abstract class ExamApiClient {
  @factoryMethod
  factory ExamApiClient(Dio dio) = _ExamApiClient;

  @GET(ApiConstants.exams)
  Future<List<ExamResponse>> getAllExams({
    @Query("page") int page = 1,
    @Query("limit") int limit = 20,
    @Header("Authorization") String? authorization,
  });

  @GET('${ApiConstants.exams}/{id}')
  Future<List<ExamDto>> getExamById(
    @Path('id') String id,
    @Header("Authorization") String? authorization,
  );

  @GET(ApiConstants.exams)
  Future<List<ExamResponse>> getExamsBySubject(
    @Query("subject") String subject, {
    @Query("page") int page = 1,
    @Query("limit") int limit = 20,
    @Header("Authorization") String? authorization,
  });

  @POST(ApiConstants.exams)
  Future<List<ExamDto>> addExam(
    @Body() ExamDto exam,
    @Header("Authorization") String? authorization,
  );
}