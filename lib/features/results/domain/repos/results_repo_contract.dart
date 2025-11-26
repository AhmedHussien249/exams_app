import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/results/domain/entity/exam_result_entity.dart';

abstract class ResultsRepoContract {
Future<BaseResponse<List<ExamResultEntity>>> getHistoryResults();}
