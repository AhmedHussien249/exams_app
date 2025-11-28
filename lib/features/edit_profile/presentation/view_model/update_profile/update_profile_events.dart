sealed class UpdateProfileEvents {}

class UpdateProfileEvent extends UpdateProfileEvents {
  final String? username;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;

  UpdateProfileEvent({
    this.username,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
  });
}
