import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';

class GetExamUseCase {
  ExamRepository examRepository;
  GetExamUseCase(this.examRepository);
  
  Future<List<ExamEntity>> invoke({int page = 1, int perPage = 20}) {
    return examRepository.getExams(page: page, perPage: perPage);
  }
}