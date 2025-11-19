import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';

@injectable 
class GetExamByIdUsecase {
  final ExamRepository examRepository; 
  GetExamByIdUsecase(this.examRepository);

  Future<ExamEntity> invoke(String id) {
    return examRepository.getExamById(id);
  }
}