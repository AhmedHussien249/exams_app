import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/features/exam_tab/data/models/exam_response/exam_response.dart';

import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@lazySingleton
@RestApi()
abstract class ApiClient {
  @factoryMethod
  factory ApiClient(Dio dio) = _ApiClient;
  @GET(ApiConstants.getAllExams)
  Future<ExamResponse> getAllExams(@Header("token") String token);
}
