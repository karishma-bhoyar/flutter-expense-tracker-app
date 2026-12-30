class ApiConstant {
  // #FastAPI server address
  static const String baseUrl = 'http://127.0.0.1:8000';

  // Authentication APIs
  static const String login = "/auth/";
  static const String register = "/users/";
  // Expense APIs
  static const String expenses = "/expenses/";
  // Profile APIs
  static const String changePassword = "/users/me/change-password";
}
