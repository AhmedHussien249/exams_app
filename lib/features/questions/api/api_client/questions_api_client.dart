
import 'package:dio/dio.dart';
import 'package:exams_app/core/constants/api_constants.dart';
import 'package:exams_app/features/questions/data/models/questions_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'questions_api_client.g.dart';

@injectable
@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class QuestionsApiClient {
  @factoryMethod
  factory QuestionsApiClient(Dio dio) = _QuestionsApiClient;

  @GET(ApiConstants.questions)
  Future<QuestionsResponse> getQuestions(
    @Header("token") String token,
    @Query("exam") String examId,
  );
}
