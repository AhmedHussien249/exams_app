import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/result.dart';
import '../entities/exam_entity.dart';

@injectable 
abstract class ExamRepository {
  Future<Result<List<ExamEntity>>> getAllExams({int page = 1, int perPage = 20});
  
  Future<ExamEntity> addExam(ExamEntity exam);
  
  Future<List<ExamEntity>> getExamsBySubject(
    String subject, {
    int page = 1,
    int perPage = 20,
  });

  Future<ExamEntity> getExamById(String id);
}
