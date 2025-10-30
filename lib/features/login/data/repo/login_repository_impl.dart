import '../../domain/repos/login_repo_contract.dart';
import '../../domain/models/user_model.dart';
import '../../domain/models/login_model.dart';

class LoginRepositoryImpl implements LoginRepoContract {
  @override
  Future<UserModel> login(LoginModel loginModel) async {
  
    await Future.delayed(Duration(seconds: 1));
     
    
    return UserModel(
      id: '1',
      name: 'Test User',
      email: loginModel.email,
      token: 'fake_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  @override
  Future<void> logout() async {
    
    print('User logged out');
  }

  @override
  Future<bool> isLoggedIn() async {
    
    return false;
  }
}