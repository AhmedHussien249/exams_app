import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';
import 'package:exams_app/features/subject_tab/domain/result.dart';

@injectable 
class ExamRepositoryImpl implements ExamRepository {
  @override
  Future<Result<List<ExamEntity>>> getAllExams({int page = 1, int perPage = 20}) {
    // TODO: implement getAllExams
    throw UnimplementedError();
  }

  @override
  Future<ExamEntity> getExamById(String id) {
    // TODO: implement getExamById
    throw UnimplementedError();
  }

  @override
  Future<List<ExamEntity>> getExamsBySubject(
    String subject, {
    int page = 1,
    int perPage = 20,
  }) {
    // TODO: implement getExamsBySubject
    throw UnimplementedError();
  }
  
  @override
  Future<ExamEntity> addExam(ExamEntity exam) {
    // TODO: implement addExam
    throw UnimplementedError();
  }
}