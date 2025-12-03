import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/edit_profile/domain/entities/logout_entity.dart';
import 'package:exams_app/features/edit_profile/domain/repo/logout_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogoutUseCase {
  final LogoutRepoContract _repo;
  LogoutUseCase(this._repo);

  Future<BaseResponse<LogoutEntity>> call() {
    return _repo.logout();
  }
}
