import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/results/data/models/cached_exam_result.dart';

class ResultsStates {
  final BaseState<List<CachedExamResult>>? resultsState;

  ResultsStates({this.resultsState});

  ResultsStates copyWith({
    BaseState<List<CachedExamResult>>? resultsState,
  }) {
    return ResultsStates(
      resultsState: resultsState ?? this.resultsState,
    );
  }
}
