import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/questions/domain/entities/question_data_entity.dart';

abstract class QuestionsRepoContract {
  Future<BaseResponse<QuestionsDataEntity>> getQuestions(String examId);
}
