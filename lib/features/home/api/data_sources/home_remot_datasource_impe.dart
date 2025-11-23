import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/home/api/api_client/api_client.dart';
import 'package:exams_app/features/home/data/data_sources/home_remote_datasource_contract.dart';
import 'package:exams_app/features/home/data/models/subject_response/subject.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRemoteDatasourceContract)
class HomeRemoteDatasourceImpe implements HomeRemoteDatasourceContract {
  final ApiClient _ApiClient;

  HomeRemoteDatasourceImpe(this._ApiClient);
  @override
  Future<BaseResponse<List<Subject>>> getAllSubjects() async {
    try {
      final response = await _ApiClient.getAllSubjects();
      List<Subject> data = response.subjects ?? [];
      return SuccessResponse<List<Subject>>(data: data);
    } catch (e) {
      return ErrorResponse(errorMessage: e.toString());
    }
  }

  
}
