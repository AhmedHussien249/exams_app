
import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/questions/data/models/questions_response.dart';

abstract class QuestionsRemoteDataSourceContract {
  Future<BaseResponse<QuestionsResponse>> getQuestions({
    required String examId,
    required String token,
  });
}
