import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';

sealed class ExamsEvents{}
class GetAllExamsEvents extends ExamsEvents{}
class SelectExamEvent extends ExamsEvents {
  final ExamEntity exam;
  SelectExamEvent(this.exam);
}