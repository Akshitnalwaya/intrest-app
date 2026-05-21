class AppException implements Exception {
  const AppException({required this.message, this.statusCode});
  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

class ServerException extends AppException {
  const ServerException({required super.message, super.statusCode});
}

class CacheException extends AppException {
  const CacheException({required super.message, super.statusCode});
}

class NetworkException extends AppException {
  const NetworkException({required super.message, super.statusCode});
}

class AuthenticationException extends AppException {
  const AuthenticationException({required super.message, super.statusCode});
}

class ValidationException extends AppException {
  const ValidationException({required super.message, super.statusCode});
}

class PermissionException extends AppException {
  const PermissionException({required super.message, super.statusCode});
}
