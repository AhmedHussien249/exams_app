import 'package:exams_app/core/storage/app_preferences.dart';
import 'package:exams_app/features/subject_tab/api/api_client/api_client.dart';
import 'package:exams_app/features/subject_tab/data/model/exam_dto.dart';
import 'package:exams_app/features/subject_tab/data/model/exam_response.dart';
import 'package:exams_app/features/subject_tab/data/datasources/exam_remote_datasource_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRemoteDatasourceContract)
class ExamRemoteDatasourceImpl implements ExamRemoteDatasourceContract {
  final ExamApiClient _apiClient;
  final AppPreferences _appPreferences;

  ExamRemoteDatasourceImpl(this._apiClient, this._appPreferences);

  @override
  Future<List<ExamResponse>> getAllExams() async {
    final token = _appPreferences.getToken();
    return await _apiClient.getAllExams(
      page: 1,
      limit: 20,
      authorization: token != null ? 'Bearer $token' : null,
    );
  }

  @override
  Future<List<ExamDto>> getExamById(String id) async {
    final token = _appPreferences.getToken();
    return await _apiClient.getExamById(
      id,  // positional argument 1
      token != null ? 'Bearer $token' : null, // positional argument 2
    );
  }

  @override
  Future<List<ExamResponse>> getExamsBySubject(String subject) async {
    final token = _appPreferences.getToken();
    return await _apiClient.getExamsBySubject(
      subject,
      page: 1,
      limit: 20,
      authorization: token != null ? 'Bearer $token' : null,
    );
  }

  @override
  Future<List<ExamDto>> addExam(ExamDto exam) async {
    final token = _appPreferences.getToken();
    return await _apiClient.addExam(
      exam,  // positional argument 1
      token != null ? 'Bearer $token' : null, // positional argument 2
    );
  }
}