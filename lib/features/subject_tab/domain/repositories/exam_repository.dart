import '../entities/exam_entity.dart';

abstract class ExamRepository {
  Future<List<ExamEntity>> getExams({
    int page = 1,
    int perPage = 20,
  });
  
  Future<List<ExamEntity>> getExamsBySubject(
    String subject, {
    int page = 1,
    int perPage = 20,
  });
  
  Future<ExamEntity> getExamById(String id);
}