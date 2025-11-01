// lib/features/login/data/models/login_response_dto.dart
class LoginResponseDto {
  final String token;
  final UserDto user;

  LoginResponseDto({required this.token, required this.user});
}

class UserDto {
  final String id;
  final String name;
  final String email;

  UserDto({required this.id, required this.name, required this.email});
}