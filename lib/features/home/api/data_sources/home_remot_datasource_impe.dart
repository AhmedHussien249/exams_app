import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/home/api/api_client/api_client.dart';
import 'package:exams_app/features/home/data/data_sources/home_remote_datasource_contract.dart';
import 'package:exams_app/features/home/data/models/singel_subject_response/category.dart';
import 'package:exams_app/features/home/data/models/subject_response/subject.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRemoteDatasourceContract)
class HomeRemotDatasourceImpe implements HomeRemoteDatasourceContract {
  final ApiClient _ApiClient;

  HomeRemotDatasourceImpe(this._ApiClient);
  @override
  Future<BaseResponse<List<Subject>>> getAllSubjects(String token) async {
    try {
      final response = await _ApiClient.getAllSubjects(token);
      List<Subject> data = response.subjects ?? [];
      return SuccessResponse<List<Subject>>(data: data);
    } catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }

  @override
  Future<BaseResponse<Category>> getSingleSubject(
    String token,
    String id,
  ) async {
    try {
      final response = await _ApiClient.getSingleSubject(token, id);
      var data = response.category;
      return SuccessResponse<Category>(data:data?? Category(id: '', name: '', icon: ''));
    } catch (e) {
      return ErrorResponse<Category>(errorMessage: e.toString());
    }
  }
}
