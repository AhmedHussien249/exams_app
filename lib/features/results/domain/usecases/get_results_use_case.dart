import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/results/domain/entity/exam_result_entity.dart';
import 'package:exams_app/features/results/domain/repos/results_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetResultsUseCase {
  final ResultsRepoContract _repo;
  GetResultsUseCase(this._repo);

  Future<BaseResponse<List<ExamResultEntity>>> call() =>
      _repo.getHistoryResults();
}
