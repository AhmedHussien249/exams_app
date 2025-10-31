// Domain/entities/forget_password_entity.dart
class ForgetPasswordEntity {
  final String message;
  final String? info;

  ForgetPasswordEntity({
    required this.message, 
    this.info
  });
}