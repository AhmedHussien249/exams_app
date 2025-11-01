// lib/features/login/data/datasources/login_local_datasource_contract.dart
import '../models/login_response_dto.dart';

abstract class LoginLocalDataSourceContract {
  Future<void> cacheUserData(LoginResponseDto userData);
  Future<LoginResponseDto?> getCachedUserData();
  Future<void> clearUserData();
}