
import '../../domain/usecases/login_usecase.dart';
import '../../domain/models/user_model.dart';

class LoginViewModel {
  final LoginUseCase loginUseCase;

  LoginViewModel(this.loginUseCase);

  Future<UserModel> login(String email, String password) async {
    return await loginUseCase.call(email, password);
  }
}