import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/result.dart';

abstract class ExamRemoteDatasourceContract {
  Future<Result<List<ExamEntity>>> getAllExams({int page = 1, int perPage = 20});
  Future<Result<List<ExamEntity>>> getExamsBySubject(
    String subject, {
    int page = 1,
    int perPage = 20,
  });
  Future<ExamEntity> getExamById(String id);
  Future<ExamEntity> addExam(ExamEntity exam);
}
