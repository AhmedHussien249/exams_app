
import '../models/user_model.dart';
import '../models/login_model.dart';
import '../repos/login_repo_contract.dart';

class LoginUseCase {
  final LoginRepoContract repository;

  LoginUseCase({required this.repository});

  Future<UserModel> call(String email, String password) {
    final loginModel = LoginModel(email: email, password: password);
    return repository.login(loginModel);  // مع return
  }
}