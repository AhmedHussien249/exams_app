import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/exam_tab/domain/use_cases/get_all_exams_use_case.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_events.dart';
import 'package:exams_app/features/exam_tab/presentation/view_model/exams_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamsViewModel extends Cubit<ExamsStates> {
  ExamsViewModel(this._examsUseCase) : super(ExamsStates());
  final GetAllExamsUseCase _examsUseCase;
  void doIntent(ExamsEvents event) {
    switch (event) {
      case GetAllExamsEvents():
        _getAllExams();
    }
  }

  Future<void> _getAllExams() async {
    emit(
      state.copyWith(getAllExams: BaseState<List<ExamEntity>>(isLoading: true)),
    );
    BaseResponse<List<ExamEntity>> response = await _examsUseCase.call();
    switch (response) {
      case SuccessResponse<List<ExamEntity>>():
        emit(
          state.copyWith(
            getAllExams: BaseState<List<ExamEntity>>(
              data: response.data,
              isLoading: false,
            ),
          ),
        );
      case ErrorResponse<List<ExamEntity>>():
        emit(
          state.copyWith(
            getAllExams: BaseState<List<ExamEntity>>(
              errorMessage: response.errorMessage,
              isLoading: false,
            ),
          ),
        );
    }
  }
}
