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
  ExamsViewModel( this._examsUseCase): super(ExamsStates());
  final GetAllExamsUseCase _examsUseCase;
  void doIntent(ExamsEvents event)
  {
    switch(event)
    {
      
      case GetAllExamsEvents():
       _getAllExams();
      case SelectExamEvent():
       _selectExam(event.exam);
    }
  }



Future<void>_getAllExams()
async{
  String token="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY5MTQyYTA1OGZiMTlhZDk1NWIyNzA3MSIsInJvbGUiOiJ1c2VyIiwiaWF0IjoxNzYyOTI5MTU3fQ.LzmgTw9eOBEKTkBtRxRdU8t2etIiSE7JN3Gi5yHE8SM"; 
  emit(state.copyWith(
    getAllExams: BaseState<List<ExamEntity>>(isLoading: true),
  ));
  BaseResponse<List<ExamEntity>> response= await _examsUseCase.call(token);
  switch(response)
  {
    
    case SuccessResponse<List<ExamEntity>>():
     emit(state.copyWith(
       getAllExams: BaseState<List<ExamEntity>>(data: response.data,isLoading: false),
     ));
    case ErrorResponse<List<ExamEntity>>():
    emit(state.copyWith(
       getAllExams: BaseState<List<ExamEntity>>(errorMessage: response.errorMessage,isLoading: false),
     ));
  }

}
void _selectExam(ExamEntity exam) {
    emit(state.copyWith(selectedExam: exam));
  }

}
 