// lib/features/login/api/datasources/login_remote_datasource_impl.dart
import '../../domain/models/login_model.dart';
import '../api_client/api_client.dart';
import '../../data/datasources/login_remote_datasource_contract.dart';
import '../../data/models/login_response_dto.dart';

class LoginRemoteDataSourceImpl implements LoginRemoteDataSourceContract {
  final RestClient apiClient;

  LoginRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<LoginResponseDto> login(LoginModel loginModel) async {
    try {
      final response = await apiClient.signin(
        LoginRequest(
          email: loginModel.email,
          password: loginModel.password,
        ),
      );
      
      return LoginResponseDto(
        token: response.token,
        user: UserDto(
          id: response.user.id,
          name: response.user.name,
          email: response.user.email,
        ),
      );
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
}