

import 'package:exams_app/config/base_state/base_state.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';

class ExamsStates {
  final BaseState<List<ExamEntity>>? loadAllExamsState;
  final BaseState<ExamEntity>? loadExamByIdState;
  final BaseState<List<ExamEntity>>? loadExamsBySubjectState;
  final BaseState<ExamEntity>? addExamState;
  final bool isExamDetailsVisible;
  final bool isSubjectFilterVisible;
  final bool isButtonEnabled;

  ExamsStates({
    this.loadAllExamsState,
    this.loadExamByIdState,
    this.loadExamsBySubjectState,
    this.addExamState,
    this.isExamDetailsVisible = false,
    this.isSubjectFilterVisible = false,
    this.isButtonEnabled = false,
  });

  ExamsStates copyWith({
    BaseState<List<ExamEntity>>? loadAllExamsState,
    BaseState<ExamEntity>? loadExamByIdState,
    BaseState<List<ExamEntity>>? loadExamsBySubjectState,
    BaseState<ExamEntity>? addExamState,
    bool? isExamDetailsVisible,
    bool? isSubjectFilterVisible,
    bool? isButtonEnabled,
  }) {
    return ExamsStates(
      loadAllExamsState: loadAllExamsState ?? this.loadAllExamsState,
      loadExamByIdState: loadExamByIdState ?? this.loadExamByIdState,
      loadExamsBySubjectState: loadExamsBySubjectState ?? this.loadExamsBySubjectState,
      addExamState: addExamState ?? this.addExamState,
      isExamDetailsVisible: isExamDetailsVisible ?? this.isExamDetailsVisible,
      isSubjectFilterVisible: isSubjectFilterVisible ?? this.isSubjectFilterVisible,
      isButtonEnabled: isButtonEnabled ?? this.isButtonEnabled,
    );
  }
}