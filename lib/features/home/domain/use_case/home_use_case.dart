import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/home/domain/entities/subject_entity.dart';
import 'package:exams_app/features/home/domain/repo/home_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeUseCase {
  final HomeRepoContract _homeRepoContract;

  HomeUseCase(this._homeRepoContract);
  Future<BaseResponse<List<SubjectEntity>>> callAllsubjects(String token) {
    return _homeRepoContract.getAllSubjects(token);
  }

  Future<BaseResponse<SubjectEntity>> callSinglesubject(
    String id,
    String token,
  ) {
    return _homeRepoContract.getSingleSubject(id, token);
  }
}
