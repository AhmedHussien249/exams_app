import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/exam_tab/data/data_sources/get_all_exams_remote_datasource_contract.dart';
import 'package:exams_app/features/exam_tab/data/models/exam_response/exam.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/exam_tab/domain/repo/get_all_exams_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: GetAllExamsRepoContract)
class GetAllExamsRepoImple implements GetAllExamsRepoContract {
  final GetAllExamsRemoteDataSourceContract _dataSource;
  GetAllExamsRepoImple(this._dataSource);
  @override
  Future<BaseResponse<List<ExamEntity>>> getAllExams() async {
    BaseResponse<List<Exam>> response = await _dataSource.getAllExams();
    switch (response) {
      case SuccessResponse<List<Exam>>():
        List<Exam> examsDtos = response.data;
        List<ExamEntity> exams = examsDtos.map((e) => e.toDomain()).toList();
        return SuccessResponse(data: exams);

      case ErrorResponse<List<Exam>>():
        return ErrorResponse(errorMessage: response.errorMessage);
    }
  }
}
