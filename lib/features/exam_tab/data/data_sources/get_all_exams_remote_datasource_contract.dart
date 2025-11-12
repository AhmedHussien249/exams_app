import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/exam_tab/data/models/exam_response/exam.dart';

abstract class GetAllExamsRemoteDataSourceContract {
  Future<BaseResponse<List<Exam>>> getAllExams(String token);
}