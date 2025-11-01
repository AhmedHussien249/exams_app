// lib/features/login/api/datasources/login_local_datasource_impl.dart
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/login_local_datasource_contract.dart';
import '../../data/models/login_response_dto.dart';

class LoginLocalDataSourceImpl implements LoginLocalDataSourceContract {
  @override
  Future<void> cacheUserData(LoginResponseDto userData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_token', userData.token);
    await prefs.setString('user_id', userData.user.id);
    await prefs.setString('user_name', userData.user.name);
    await prefs.setString('user_email', userData.user.email);
  }

  @override
  Future<LoginResponseDto?> getCachedUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('user_token');
    final id = prefs.getString('user_id');
    final name = prefs.getString('user_name');
    final email = prefs.getString('user_email');

    if (token != null && id != null) {
      return LoginResponseDto(
        token: token,
        user: UserDto(id: id, name: name ?? '', email: email ?? ''),
      );
    }
    return null;
  }

  @override
  Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_token');
    await prefs.remove('user_id');
    await prefs.remove('user_name');
    await prefs.remove('user_email');
  }
}