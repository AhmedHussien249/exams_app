import 'package:exams_app/features/results/data/models/cached_exam_result.dart';
import 'package:exams_app/features/results/domain/repos/results_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetResultsUseCase {
  final ResultsRepoContract _repo;
  GetResultsUseCase(this._repo);

  List<CachedExamResult> call() => _repo.getHistoryResults();
}
