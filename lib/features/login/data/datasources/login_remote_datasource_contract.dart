// lib/features/login/data/datasources/login_remote_datasource_contract.dart
import '../../domain/models/login_model.dart';
import '../models/login_response_dto.dart';

abstract class LoginRemoteDataSourceContract {
  Future<LoginResponseDto> login(LoginModel loginModel);
}