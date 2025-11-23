class ApiErrorsConstants {
  // Existing errors
  static const String badRequestError = "Bad request. Please check your input.";
  static const String noContent = "No content available.";
  static const String forbiddenError = "Access forbidden.";
  static const String unauthorizedError = "Unauthorized. Please login again.";
  static const String notFoundError = "Resource not found.";
  static const String conflictError = "Conflict error occurred.";
  static const String internalServerError = "Server error. Please try again later.";
  static const String unknownError = "An unexpected error occurred.";
  static const String timeoutError = "Request timeout. Please try again.";
  static const String defaultError = "Something went wrong.";
  static const String cacheError = "Cache error occurred.";
  static const String noInternetError = "No internet connection. Please check your network.";
  static const String loadingMessage = "Loading...";
  static const String retryAgainMessage = "Please try again.";
  
  // New errors for ErrorHandler
  static const String connectionTimeoutError = "Connection timeout. Please check your internet and try again.";
  static const String sendTimeoutError = "Request timeout. Please try again.";
  static const String receiveTimeoutError = "Server took too long to respond. Please try again.";
  static const String requestCancelledError = "Request was cancelled.";
  static const String connectionError = "No internet connection. Please check your network.";
  static const String badCertificateError = "Security certificate error.";
  static const String networkError = "Network error occurred. Please try again.";
  static const String serviceUnavailableError = "Service unavailable. Please try again later.";
  static const String userError = "User data or token is missing.";
  static const String userSessionError = "Failed to save user session:";
}