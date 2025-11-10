import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/home/data/data_sources/home_remote_datasource_contract.dart';
import 'package:exams_app/features/home/data/models/singel_subject_response/category.dart';
import 'package:exams_app/features/home/data/models/subject_response/subject.dart';
import 'package:exams_app/features/home/domain/entities/subject_entity.dart';
import 'package:exams_app/features/home/domain/repo/home_repo_contract.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRepoContract)
class HomeRepoImple implements HomeRepoContract {
  final HomeRemoteDatasourceContract _homeRemoteDatasourceContract;

  HomeRepoImple(this._homeRemoteDatasourceContract);
  @override
  Future<BaseResponse<List<SubjectEntity>>> getAllSubjects(String token) async {
    BaseResponse<List<Subject>> subjectsResponse =
        await _homeRemoteDatasourceContract.getAllSubjects(token);
    switch (subjectsResponse) {
      case SuccessResponse<List<Subject>>():
        List<Subject> subjectsDTOs = subjectsResponse.data;
        List<SubjectEntity> subjects = subjectsDTOs
            .map((e) => e.toDomain())
            .toList();
        return SuccessResponse<List<SubjectEntity>>(data: subjects);
      case ErrorResponse<List<Subject>>():
        return ErrorResponse<List<SubjectEntity>>(
          errorMessage: subjectsResponse.errorMessage,
        );
    }
  }

  @override
  Future<BaseResponse<SubjectEntity>> getSingleSubject(
    String id,
    String token,
  ) async {
    BaseResponse<Category> response =
        await _homeRemoteDatasourceContract.getSingleSubject(id, token);

    switch (response) {
      case SuccessResponse<Category>():
        final subjectsDTOs = response.data;
        final subject = subjectsDTOs.toDomain();
        return SuccessResponse<SubjectEntity>(data: subject);

      case ErrorResponse<Category>():
        return ErrorResponse<SubjectEntity>(
          errorMessage: response.errorMessage,
        );
    }
  }
}
