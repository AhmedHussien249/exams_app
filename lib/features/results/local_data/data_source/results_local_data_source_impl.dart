import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/features/results/data/data_source/results_local_data_source_contract.dart';
import 'package:exams_app/features/results/data/models/cached_exam_result.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ResultsLocalDataSourceContract)
class ResultsLocalDataSourceImpl implements ResultsLocalDataSourceContract {
  final AppPreferences _appPreferences;

  ResultsLocalDataSourceImpl(this._appPreferences);

  @override
  Future<BaseResponse<List<CachedExamResult>>> getHistoryResults() async {
    try {
      final results = _appPreferences.getCachedResults();
      return SuccessResponse(data: results);
    } catch (e) {
      return ErrorResponse(
          errorMessage: "${AppStrings.failedToLoadResults} $e");
    }
  }
}
