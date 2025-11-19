import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';
import 'package:exams_app/features/subject_tab/domain/result.dart';
import 'package:exams_app/features/subject_tab/data/datasources/exam_remote_datasource_contract.dart';

@injectable 
class ExamRepositoryImpl implements ExamRepository {
  final ExamRemoteDatasourceContract _remoteDataSource;

  ExamRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<List<ExamEntity>>> getAllExams({int page = 1, int perPage = 20}) {
    return _remoteDataSource.getAllExams(page: page, perPage: perPage);
  }

  @override
  Future<ExamEntity> getExamById(String id) {
    return _remoteDataSource.getExamById(id);
  }

  @override
  Future<Result<List<ExamEntity>>> getExamsBySubject( // 🔥 غيري لـ Result
    String subject, {
    int page = 1,
    int perPage = 20,
  }) {
    return _remoteDataSource.getExamsBySubject(subject, page: page, perPage: perPage);
  }
  
  @override
  Future<ExamEntity> addExam(ExamEntity exam) {
    return _remoteDataSource.addExam(exam);
  }
}