class AppStrings {
  // ============= LOGIN SCREEN =============
  
  static const String loginTitle = "Sign in";
  static const String emailLabel = "Email";
  static const String emailHint = "enter your email";
  static const String passwordLabel = "Password";
  static const String passwordHint = "enter your password";
  static const String forgetPassword = "Forget password?";
  static const String loginButton = "Sign in";
  static const String dontHaveAccount = "Don't have an account? ";
  static const String signUp = "Sign up";
  
  // ============= REGISTER SCREEN =============
  
  static const String registerTitle = "Create Account";
  static const String userNameLabel = "User name";
  static const String userNameHint = "enter your name";
  static const String firstNameLabel = "First name";
  static const String firstNameHint = "enter your first name";
  static const String lastNameLabel = "Last name";
  static const String lastNameHint = "enter your last name";
  static const String phoneLabel = "Phone number";
  static const String phoneHint = "enter your phone number";
  static const String confirmPasswordLabel = "Confirm password";
  static const String confirmPasswordHint = "Re-enter your password";
  static const String registerButton = "Create Account";
  static const String alreadyHaveAccount = "Already have account? ";
  static const String login = "Login";
  
  // ============= FORGET PASSWORD SCREEN =============
  
  static const String forgetPasswordTitle = "Forget password";
  static const String forgetPasswordInstruction = 
      "Please enter your email associated to your account";
  static const String continueButton = "Continue";
  
  // ============= RESET PASSWORD SCREEN =============
  
  static const String resetPasswordTitle = "Reset password";
  static const String newPasswordLabel = "New password";
  static const String newPasswordHint = "enter your new password";
  static const String confirmNewPasswordLabel = "Confirm new password";
  static const String confirmNewPasswordHint = "Re-enter your new password";
  static const String resetButton = "Reset Password";
  
  // ============= VERIFICATION CODE SCREEN =============
  
  static const String verificationTitle = "Verification code";
  static const String verificationInstruction = 
      "We have sent a verification code to your email";
  static const String verifyButton = "Verify";
  static const String didntReceiveCode = "Didn't receive the code? ";
  static const String resend = "Resend";
  
  // ============= VALIDATION MESSAGES =============
  
  static const String emailRequired = "Email is required";
  static const String emailInvalid = "Please enter a valid email";
  static const String passwordRequired = "Password is required";
  static const String passwordTooShort = "Password must be at least 8 characters";
  static const String passwordWeak = "Password must contain uppercase, lowercase, number and special character";
  static const String passwordMismatch = "Passwords don't match";
  static const String nameRequired = "Name is required";
  static const String firstNameRequired = "First name is required";
  static const String lastNameRequired = "Last name is required";
  static const String phoneRequired = "Phone number is required";
  static const String phoneInvalid = "Please enter a valid Egyptian phone number";
  
  // ============= PASSWORD REQUIREMENTS =============
  
  static const String passwordRequirements = "Password must contain:";
  static const String requirementLowercase = "At least one lowercase letter";
  static const String requirementUppercase = "At least one uppercase letter";
  static const String requirementNumber = "At least one number";
  static const String requirementSpecialChar = "At least one special character";
  static const String requirementMinLength = "At least 8 characters";
  
  // ============= ERROR MESSAGES =============
  
  static const String errorInvalidCredentials = "Invalid email or password";
  static const String errorEmailAlreadyExists = "Email already exists";
  static const String errorWeakPassword = "Password is too weak";
  static const String errorUserNotFound = "User not found";
  static const String errorNetworkError = "Network error. Please check your connection";
  static const String errorTimeout = "Connection timeout. Please try again";
  static const String errorServerError = "Server error. Please try again later";
  static const String errorUnknown = "Something went wrong. Please try again";
  
  // ============= SUCCESS MESSAGES =============
  
  static const String successAccountCreated = "Account created successfully";
  static const String successPasswordReset = "Password reset successfully";
  static const String successCodeSent = "Verification code sent to your email";
  static const String successVerified = "Email verified successfully";
  static const String successLogin = "Login successful";
  
  // ============= LOADING MESSAGES =============
  
  static const String loadingSigningIn = "Signing in...";
  static const String loadingCreatingAccount = "Creating account...";
  static const String loadingSendingCode = "Sending code...";
  static const String loadingVerifying = "Verifying...";
  static const String loadingResettingPassword = "Resetting password...";
  
  // ============= GENERAL =============
  
  static const String or = "OR";
  static const String cancel = "Cancel";
  static const String ok = "OK";
  static const String retry = "Retry";
  static const String close = "Close";
  static const String submit = "Submit";
  static const String next = "Next";
  static const String back = "Back";
  static const String skip = "Skip";
  static const String done = "Done";
}