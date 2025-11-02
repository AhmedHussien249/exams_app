import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/login/data/models/login_request.dart';
import 'package:exams_app/features/login/domain/entity/user_entity.dart';
import 'package:exams_app/features/login/domain/repos/login_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase {
  final LoginRepoContract _repo;

  LoginUseCase(this._repo);

  Future<BaseResponse<UserEntity>> call({
    required String email,
    required String password,
  }) async {
    final request = LoginRequest(email: email, password: password);
    return await _repo.login(request);
  }
}
