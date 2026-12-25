import 'dart:developer' as developer;

/// Log severity levels for structured diagnostics.
enum LogLevel {
  debug(500),
  info(800),
  warning(900),
  error(1000);

  const LogLevel(this.value);
  final int value;
}

/// Structured application logger backed by `dart:developer`.
class AppLogger {
  const AppLogger({required this.verboseEnabled});

  final bool verboseEnabled;

  void debug(String tag, String message) {
    if (!verboseEnabled) return;
    _emit(LogLevel.debug, tag, message);
  }

  void info(String tag, String message) {
    _emit(LogLevel.info, tag, message);
  }

  void warning(String tag, String message, [Object? error, StackTrace? st]) {
    _emit(LogLevel.warning, tag, message, error: error, stackTrace: st);
  }

  void error(String tag, String message, [Object? error, StackTrace? st]) {
    _emit(LogLevel.error, tag, message, error: error, stackTrace: st);
  }

  void _emit(
    LogLevel level,
    String tag,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    developer.log(
      message,
      name: 'HiFiPlayer.$tag',
      level: level.value,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
