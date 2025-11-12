import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';

class ExamsStates {
  BaseState<List<ExamEntity>>? getAllExams;
   ExamEntity? selectedExam;
  ExamsStates({this.getAllExams,this.selectedExam});
    ExamsStates copyWith({
    BaseState<List<ExamEntity>>? getAllExams,
    ExamEntity? selectedExam,


  }) 
  {
    return ExamsStates(
      getAllExams: getAllExams ?? this.getAllExams,
      selectedExam: selectedExam??this.selectedExam
    
    );
  }
}