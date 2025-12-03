class ApiConstants {
  static const String apiBaseUrl = "https://exam.elevateegy.com/api/v1/";

  static const String login = "auth/signin";
  static const String signup = "auth/signup";
  static const String changePassword = "auth/changePassword";
  static const String forgetPassword = "auth/forgotPassword";
  static const String verifyResetCode = "auth/verifyResetCode";
  static const String resetPassword = "auth/resetPassword";
  static const String questions = "questions";

  static const String subjects = "/subjects";
  static const String subjectById = "/subjects/{id}";
  static const String getAllExams = "exams";
  static const String getLoggedUserInfo = "auth/profileData";
  static const String updateProfile = "auth/editProfile";
  static const String logout = "auth/logout";
}
