class ApiConfig {
  // Base URL - Change this when needed
  static const String baseUrl = 'http://192.168.1.3:5039';

  // API Endpoints
  static const String loginEndpoint = '/api/Auth/Login';
  static const String registerStudentEndpoint = '/api/Auth/Register/Student';

  // Full URLs
  static String get loginUrl => '$baseUrl$loginEndpoint';
  static String get registerStudentUrl => '$baseUrl$registerStudentEndpoint';

  // Headers
  static Map<String, String> get headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
}
