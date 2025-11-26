import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/results/domain/entity/exam_result_entity.dart'; // Entity

class ResultsStates {
  final BaseState<List<ExamResultEntity>>? resultsState;

  ResultsStates({this.resultsState});

  ResultsStates copyWith({
    BaseState<List<ExamResultEntity>>? resultsState,
  }) {
    return ResultsStates(
      resultsState: resultsState ?? this.resultsState,
    );
  }
}
