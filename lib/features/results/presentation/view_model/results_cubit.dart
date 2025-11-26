import 'package:exams_app/features/results/data/models/cached_exam_result.dart';
import 'package:exams_app/features/results/domain/usecases/get_results_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

// State
abstract class ResultsState {}
class ResultsInitial extends ResultsState {}
class ResultsEmpty extends ResultsState {}
class ResultsLoaded extends ResultsState {
  final List<CachedExamResult> results;
  ResultsLoaded(this.results);
}

// Cubit
@injectable
class ResultsCubit extends Cubit<ResultsState> {
  final GetResultsUseCase _getResultsUseCase;

  ResultsCubit(this._getResultsUseCase) : super(ResultsInitial());

  void getResults() {
    final results = _getResultsUseCase.call();
    if (results.isEmpty) {
      emit(ResultsEmpty());
    } else {
      emit(ResultsLoaded(results));
    }
  }
}
