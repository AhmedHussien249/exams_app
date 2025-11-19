import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';

@injectable
class AddExamUseCase {
  final ExamRepository examRepository;
  AddExamUseCase(this.examRepository);

  Future<ExamEntity> invoke(ExamEntity exam) {
    return examRepository.addExam(exam);
  }
}