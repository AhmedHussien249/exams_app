import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/results/data/models/cached_exam_result.dart';

abstract class ResultsLocalDataSourceContract {
  Future<BaseResponse<List<CachedExamResult>>> getHistoryResults();
}
