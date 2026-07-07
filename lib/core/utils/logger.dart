import 'package:flutter/foundation.dart';

/// Log severity levels.
enum LogLevel {
  debug,
  info,
  warning,
  error,
}

/// Lightweight logger for development and debugging.
abstract final class AppLogger {
  static LogLevel minLevel = kDebugMode ? LogLevel.debug : LogLevel.warning;

  static void debug(String message, {String? tag}) {
    _log(LogLevel.debug, message, tag: tag);
  }

  static void info(String message, {String? tag}) {
    _log(LogLevel.info, message, tag: tag);
  }

  static void warning(String message, {String? tag}) {
    _log(LogLevel.warning, message, tag: tag);
  }

  static void error(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    _log(LogLevel.error, message, tag: tag);
    if (error != null) {
      debugPrint('[${tag ?? 'Convertiq'}][ERROR] Error: $error');
    }
    if (stackTrace != null) {
      debugPrint('[${tag ?? 'Convertiq'}][ERROR] StackTrace: $stackTrace');
    }
  }

  static void _log(LogLevel level, String message, {String? tag}) {
    if (!_shouldLog(level)) return;

    final prefix = switch (level) {
      LogLevel.debug => 'DEBUG',
      LogLevel.info => 'INFO',
      LogLevel.warning => 'WARN',
      LogLevel.error => 'ERROR',
    };

    debugPrint('[${tag ?? 'Convertiq'}][$prefix] $message');
  }

  static bool _shouldLog(LogLevel level) {
    const order = [
      LogLevel.debug,
      LogLevel.info,
      LogLevel.warning,
      LogLevel.error,
    ];

    return order.indexOf(level) >= order.indexOf(minLevel);
  }
}
