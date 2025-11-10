import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/home/data/models/singel_subject_response/category.dart';
import 'package:exams_app/features/home/data/models/subject_response/subject.dart';

abstract class HomeRemoteDatasourceContract {
  Future<BaseResponse<List<Subject>>> getAllSubjects(String token);
  Future<BaseResponse<Category>> getSingleSubject(
    String token,
    String id,
  );
}
