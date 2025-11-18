import 'package:exams_app/features/subject_tab/api/api_client/api_client.dart';
import 'package:exams_app/features/subject_tab/api/api_utils.dart';
import 'package:exams_app/features/subject_tab/api/model/response/exam_response.dart';
import 'package:exams_app/features/subject_tab/data/datasources/exam_remote_datasource_contract.dart';
import 'package:exams_app/features/subject_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/subject_tab/domain/result.dart';

class ExamRemoteDatasourceImpl implements ExamRemoteDatasourceContract {
  ApiClient apiClient;
  ExamRemoteDatasourceImpl(this.apiClient);

  @override
  Future<ExamEntity> addExam(ExamEntity exam) async {
    var examToSend = exam.toExam();
    var response = await apiClient.addExam(examToSend);
    return response.toExam();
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
        perPage: perPage,
      );
      return response.exams?.map((exam) => exam.toExam()).toList() ?? [];
    });
  }

  @override
  Future<ExamEntity> getExamById(String id) {
    // TODO: implement getExamById
    throw UnimplementedError();
  }
  
  @override
  Future<Result<List<ExamEntity>>> getExamsBySubject(String subject, {int page = 1, int perPage = 20}) {
    // TODO: implement getExamsBySubject
    throw UnimplementedError();
  }
}
