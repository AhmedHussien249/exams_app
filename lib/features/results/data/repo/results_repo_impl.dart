import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/results/data/models/cached_exam_result.dart';
import 'package:exams_app/features/results/domain/repos/results_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultsRepoContract)
class ResultsRepoImpl implements ResultsRepoContract {
  final AppPreferences _appPreferences;

  ResultsRepoImpl(this._appPreferences);

  @override
  List<CachedExamResult> getHistoryResults() {
    return _appPreferences.getCachedResults();
  }
}
