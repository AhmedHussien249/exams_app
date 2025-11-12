import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';

abstract class GetAllExamsRepoContract {
  Future<BaseResponse< List<ExamEntity>>> getAllExams(String token);
}