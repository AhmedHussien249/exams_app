import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';

class ExamsStates {
  BaseState<List<ExamEntity>>? getAllExams;

  ExamsStates({this.getAllExams});
    ExamsStates copyWith({
    BaseState<List<ExamEntity>>? getAllExams,
    


  }) 
  {
    return ExamsStates(
      getAllExams: getAllExams ?? this.getAllExams,
     
    
    );
  }
}