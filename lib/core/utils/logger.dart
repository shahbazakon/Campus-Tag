import 'dart:developer' as developer;

/// Lightweight logger to keep logs consistent.
class AppLogger {
  AppLogger._();

  static void log(String message, {Object? metadata}) {
    final buffer = StringBuffer(message);
    if (metadata != null) {
      buffer.write(' | $metadata');
    }
    developer.log(buffer.toString(), name: 'App');
  }
}
