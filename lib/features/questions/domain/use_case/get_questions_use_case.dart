import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/questions/domain/entities/question_data_entity.dart';
import 'package:exams_app/features/questions/domain/repo/questions_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetQuestionsUseCase {
  final QuestionsRepoContract _repo;

  GetQuestionsUseCase(this._repo);

  Future<BaseResponse<QuestionsDataEntity>> call({
    required String examId,
  }) async {
    return await _repo.getQuestions(examId);
  }
}
