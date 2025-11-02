// lib/features/login/presentation/view_model/login_events.dart

sealed class LoginEvents {}

/// Event to initialize controllers, listeners, and load "Remember Me"
class InitLogin extends LoginEvents {}

/// Event to dispose controllers
class DisposeLogin extends LoginEvents {}

/// Event to toggle password visibility
class TogglePasswordVisibility extends LoginEvents {}

/// Event to update "Remember Me" checkbox
class SetRememberMe extends LoginEvents {
  final bool value;
  SetRememberMe(this.value);
}

/// Event to validate form and trigger API call
class ValidateAndSubmit extends LoginEvents {}

/// Internal event to update button state based on text fields
class UpdateButtonState extends LoginEvents {}

/// The API call event, triggered by ValidateAndSubmit
class DoLoginEvent extends LoginEvents {
  final String email;
  final String password;

  DoLoginEvent({required this.email, required this.password});
}
