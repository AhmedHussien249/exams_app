import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/results/data/models/cached_exam_result.dart';
import 'package:exams_app/features/results/domain/repos/results_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultsRepoContract)
class ResultsRepoImpl implements ResultsRepoContract {
  final AppPreferences _appPreferences;

  ResultsRepoImpl(this._appPreferences);

  @override
  Future<BaseResponse<List<CachedExamResult>>> getHistoryResults() async {
    try {
      final results = _appPreferences.getCachedResults();
      return SuccessResponse(data: results);
    } catch (e) {
      return ErrorResponse(errorMessage: "${AppStrings.failedToLoadResults} $e");
    }
  }
}
