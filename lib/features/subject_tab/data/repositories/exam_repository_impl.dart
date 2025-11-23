import 'package:exams_app/features/subject_tab/data/model/exam_dto.dart';
import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/repositories/exam_repository.dart';
import 'package:exams_app/features/subject_tab/data/datasources/exam_remote_datasource_contract.dart';

@injectable 
class ExamRepositoryImpl implements ExamRepository {
  final ExamRemoteDatasourceContract _remoteDataSource;

  ExamRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<ExamEntity>> getAllExams({int page = 1, int perPage = 20}) async {
    try {
      final result = await _remoteDataSource.getAllExams();
      return result.map((response) => response.toExam()).toList();
    } catch (e) {
      throw Exception('Failed to load exams: $e'); 
    }
  }

  @override
  Future<ExamEntity> getExamById(String id) async {
    try {
      final result = await _remoteDataSource.getExamById(id);
      return result.first.toExam();
    } catch (e) {
      throw Exception('Failed to load exam: $e'); 
    }
  }

  @override
  Future<List<ExamEntity>> getExamsBySubject(
    String subject, {
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final result = await _remoteDataSource.getExamsBySubject(subject);
      return result.map((response) => response.toExam()).toList();
    } catch (e) {
      throw Exception('Failed to load exams by subject: $e');
    }
  }
  
  @override
  Future<ExamEntity> addExam(ExamEntity exam) async {
    try {
      final result = await _remoteDataSource.addExam(exam.toDto());
      return result.first.toExam();
    } catch (e) {
      throw Exception('Failed to add exam: $e'); 
    }
  }
}