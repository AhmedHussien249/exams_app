import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';

@injectable 
class GetExamBySubjectsUseCase {
  final ExamRepository examRepository; 
  GetExamBySubjectsUseCase(this.examRepository);

  Future<List<ExamEntity>> invoke(
    String subject, {
    int page = 1,
    int perPage = 20,
  }) {
    return examRepository.getExamsBySubject(
      subject,
      page: page,
      perPage: perPage,
    );
  }
}