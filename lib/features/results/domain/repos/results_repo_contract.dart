
import 'package:exams_app/features/results/data/models/cached_exam_result.dart';

abstract class ResultsRepoContract {
  List<CachedExamResult> getHistoryResults();
}
