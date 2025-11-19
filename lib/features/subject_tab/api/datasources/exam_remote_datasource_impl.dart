import 'package:injectable/injectable.dart'; 
import 'package:exams_app/features/subject_tab/api/api_client/api_client.dart';
import 'package:exams_app/features/subject_tab/api/api_utils.dart';
import 'package:exams_app/features/subject_tab/api/model/exam_dto.dart';
import 'package:exams_app/features/subject_tab/data/datasources/exam_remote_datasource_contract.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/result.dart';

@injectable 
class ExamRemoteDatasourceImpl implements ExamRemoteDatasourceContract {
  final ApiClient apiClient; 
  ExamRemoteDatasourceImpl(this.apiClient);

  @override
  Future<ExamEntity> addExam(ExamEntity exam) async {
    try {
      var examToSend = exam.toDto();
      var response = await apiClient.addExam(examToSend);
      return response.first.toExam();
    } catch (e) {
      throw Exception('Failed to add exam: $e');
    }
  }

  @override
  Future<Result<List<ExamEntity>>> getAllExams({
    int page = 1,
    int perPage = 20,
  }) async {
    return executeApi<List<ExamEntity>>(() async {
      var response = await apiClient.getAllExams(
        page: page,
        limit: perPage,
      );
      return response.map((examResponse) => examResponse.toExam()).toList();
    });
  }

  @override
  Future<ExamEntity> getExamById(String id) async {
    try {
      var response = await apiClient.getExamById(id);
      return response.first.toExam();
    } catch (e) {
      throw Exception('Failed to get exam: $e');
    }
  }
  
  @override
  Future<Result<List<ExamEntity>>> getExamsBySubject(
    String subject, 
    {int page = 1, int perPage = 20}
  ) async {
    return executeApi<List<ExamEntity>>(() async {
      var response = await apiClient.getExamsBySubject(
        subject,
        page: page,
        limit: perPage,
      );
      return response.map((examResponse) => examResponse.toExam()).toList();
    });
  }
}