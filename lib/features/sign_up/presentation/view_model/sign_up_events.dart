// lib/features/sign_up/presentation/view_model/sign_up_events.dart

sealed class SignUpEvents {}

/// Event to initialize controllers and listeners
class InitSignUp extends SignUpEvents {}

/// Event to dispose controllers
class DisposeSignUp extends SignUpEvents {}

/// Event to toggle password visibility
class TogglePasswordVisibility extends SignUpEvents {}

/// Event to toggle confirm password visibility
class ToggleConfirmPasswordVisibility extends SignUpEvents {}

/// Event to validate form and trigger API call
class ValidateAndSubmit extends SignUpEvents {}

/// Internal event to update button state based on text fields
class UpdateButtonState extends SignUpEvents {}

/// The original event, now triggered by ValidateAndSubmit
class DoSignUpEvent extends SignUpEvents {
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String password;

  DoSignUpEvent({
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.password,
  });
}
