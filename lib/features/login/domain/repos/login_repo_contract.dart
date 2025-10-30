import '../models/user_model.dart';
import '../models/login_model.dart';

abstract class LoginRepoContract {
  Future<UserModel> login(LoginModel loginModel);
  Future<void> logout();
  Future<bool> isLoggedIn();
}