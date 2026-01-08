/// Exceptions thrown by data sources before being mapped to failures.
class ServerException implements Exception {
  ServerException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;
}

class CacheException implements Exception {
  CacheException(this.message);
  final String message;
}

class NetworkException implements Exception {
  NetworkException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;
}

class ValidationException implements Exception {
  ValidationException(this.message);
  final String message;
}

class AuthenticationException implements Exception {
  AuthenticationException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;
}
