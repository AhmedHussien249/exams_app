import 'package:exams_app/config/base_response/base_response.dart';
import 'package:exams_app/features/sign_up/data/models/sign_up_request.dart';
import 'package:exams_app/features/sign_up/domain/entity/user_entity.dart';
import 'package:exams_app/features/sign_up/domain/repos/sign_up_repo_contract.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignUpUseCase {
  final SignUpRepoContract _repo;

  SignUpUseCase(this._repo);

  Future<BaseResponse<UserEntity>> call({
    required String username,
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String password,
  }) async {
    final request = SignUpRequest(
      username: username,
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
      password: password,
      rePassword: password,
    );

    return await _repo.signUp(request);
  }
}
