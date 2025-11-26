import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/results/data/models/cached_exam_result.dart';
import 'package:exams_app/features/results/domain/usecases/get_results_use_case.dart';
import 'package:exams_app/features/results/presentation/view_model/results_events.dart';
import 'package:exams_app/features/results/presentation/view_model/results_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResultsViewModel extends Cubit<ResultsStates> {
  final GetResultsUseCase _getResultsUseCase;

  ResultsViewModel(this._getResultsUseCase) : super(ResultsStates());

  void doIntent(ResultsEvents event) {
    switch (event) {
      case GetHistoryResultsEvent():
        _getResults();
    }
  }

  Future<void> _getResults() async {
    emit(state.copyWith(
      resultsState: BaseState(isLoading: true),
    ));

    final response = await _getResultsUseCase.call();

    switch (response) {
      case SuccessResponse<List<CachedExamResult>>():
        emit(state.copyWith(
          resultsState: BaseState(isLoading: false, data: response.data),
        ));
      case ErrorResponse<List<CachedExamResult>>():
        emit(state.copyWith(
          resultsState: BaseState(
            isLoading: false,
            errorMessage: response.errorMessage,
          ),
        ));
    }
  }
}
