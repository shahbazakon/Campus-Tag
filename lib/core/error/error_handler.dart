import 'dart:developer';

import 'failures.dart';
import 'exceptions.dart';

/// Maps low-level exceptions to domain-level failures and provides user-friendly messages.
class ErrorHandler {
  const ErrorHandler._();

  static Failure mapException(Exception exception) {
    switch (exception) {
      case ServerException(:final message, :final statusCode):
        return ServerFailure(
          _messageOrDefault(message, 'Server error', statusCode),
        );
      case CacheException(:final message):
        return CacheFailure(_messageOrDefault(message, 'Cache error'));
      case NetworkException(:final message, :final statusCode):
        return NetworkFailure(
          _messageOrDefault(message, 'Network error', statusCode),
        );
      case ValidationException(:final message):
        return ValidationFailure(
          _messageOrDefault(message, 'Validation error'),
        );
      case AuthenticationException(:final message, :final statusCode):
        return AuthenticationFailure(
          _messageOrDefault(message, 'Authentication error', statusCode),
        );
      default:
        return ServerFailure('Unexpected error occurred');
    }
  }

  static String toUserMessage(Failure failure) {
    if (failure is NetworkFailure)
      return 'Please check your internet connection.';
    if (failure is AuthenticationFailure)
      return 'Your session expired. Please sign in again.';
    if (failure is ValidationFailure) return failure.message;
    return failure.message.isNotEmpty
        ? failure.message
        : 'Something went wrong.';
  }

  static void logError(Object error, [StackTrace? stackTrace]) {
    log('Error: $error', stackTrace: stackTrace);
  }

  static String _messageOrDefault(
    String message,
    String fallback, [
    int? statusCode,
  ]) {
    if (message.isNotEmpty) return message;
    if (statusCode != null) return '$fallback (code: $statusCode)';
    return fallback;
  }
}
