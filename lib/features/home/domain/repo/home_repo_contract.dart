import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/home/domain/entities/subject_entity.dart';

abstract class HomeRepoContract {
  Future<BaseResponse<List<SubjectEntity>>> getAllSubjects(String token);
  Future<BaseResponse<SubjectEntity>> getSingleSubject(String id, String token);
}
