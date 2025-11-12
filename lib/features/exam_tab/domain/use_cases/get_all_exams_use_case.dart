import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/exam_tab/domain/entities/exam_entity.dart';
import 'package:exams_app/features/exam_tab/domain/repo/get_all_exams_repo_contract.dart';
import 'package:injectable/injectable.dart';
@injectable
class GetAllExamsUseCase {
  final GetAllExamsRepoContract _repo;
  GetAllExamsUseCase(this._repo);
  Future<BaseResponse<List<ExamEntity>>> call(String token) => _repo.getAllExams(token);

}