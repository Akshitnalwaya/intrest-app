class ApiConstants {
  ApiConstants._();

  static const String baseUrlDev = 'https://api.moneyinterest.dev';

  // Auth Endpoints
  static const String googleSignIn = '/api/v1/auth/google-sign-in';
  static const String logout = '/api/v1/auth/logout';
  static const String getMe = '/api/v1/auth/me';
  static const String deleteAccount = '/api/v1/auth/account';

  // User Endpoints
  static const String updateProfile = '/api/v1/user/update-profile';

  // Timeout durations
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 60);
  static const Duration sendTimeout = Duration(seconds: 60);
}
