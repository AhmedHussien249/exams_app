sealed class ChangePasswordEvents {}

class ChangePasswordEvent extends ChangePasswordEvents {
  final String oldPassword;
  final String newPassword;
  final String confirmPassword;

  ChangePasswordEvent({
    required this.oldPassword,
    required this.newPassword,
    required this.confirmPassword,
  });
}
