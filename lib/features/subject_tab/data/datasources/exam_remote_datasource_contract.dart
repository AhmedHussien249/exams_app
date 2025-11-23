// exam_remote_datasource_contract.dart
import 'package:exams_app/features/subject_tab/data/model/exam_dto.dart';
import 'package:exams_app/features/subject_tab/data/model/exam_response.dart';

abstract class ExamRemoteDatasourceContract {
  Future<List<ExamResponse>> getAllExams();
  Future<List<ExamDto>> getExamById(String id);
  Future<List<ExamResponse>> getExamsBySubject(String subject);
  Future<List<ExamDto>> addExam(ExamDto exam);
}