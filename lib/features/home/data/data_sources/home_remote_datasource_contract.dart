import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/home/data/models/subject_response/subject.dart';

abstract class HomeRemoteDatasourceContract {
  Future<BaseResponse<List<Subject>>> getAllSubjects();
  
}
