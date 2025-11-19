import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';
import 'package:exams_app/features/subject_tab/domain/result.dart';

@injectable 
class GetExamUseCase {
  final ExamRepository examRepository; 
  GetExamUseCase(this.examRepository);

  Future<Result<List<ExamEntity>>> invoke({int page = 1, int perPage = 20}) {
    return examRepository.getAllExams(page: page, perPage: perPage);
  }
}