// This file is part of divine_camera and is covered by the Mozilla Public
// License, v. 2.0 (see the LICENSE file at the repository root).
//
// It provides the small `Log` / `LogCategory` surface the plugin's method
// channel calls. In the dissipate fork this was originally supplied by a
// separate `unified_logger` shim package; it has been inlined here so the
// plugin has no path or workspace dependencies and resolves standalone. The
// API is unchanged from that shim.

import 'dart:developer' as developer;

/// Log categories. Only [LogCategory.video] is used by the camera plugin; the
/// rest exist so the surface matches the API this was extracted from.
enum LogCategory {
  relay('RELAY'),
  video('VIDEO'),
  ui('UI'),
  auth('AUTH'),
  storage('STORAGE'),
  api('API'),
  system('SYSTEM');

  const LogCategory(this.label);

  final String label;
}

/// Severity, ordered least to most severe.
enum LogLevel { verbose, debug, info, warning, error }

/// The logging surface `divine_camera` calls.
///
/// Forwards to `dart:developer`. `log` levels follow the standard
/// `package:logging` scale so a release build's log viewer sorts them sensibly.
abstract final class Log {
  static void verbose(String message,
          {String? name,
          LogCategory? category,
          Object? error,
          StackTrace? stackTrace}) =>
      _emit(LogLevel.verbose, message, name, category, error, stackTrace);

  static void debug(String message,
          {String? name,
          LogCategory? category,
          Object? error,
          StackTrace? stackTrace}) =>
      _emit(LogLevel.debug, message, name, category, error, stackTrace);

  static void info(String message,
          {String? name,
          LogCategory? category,
          Object? error,
          StackTrace? stackTrace}) =>
      _emit(LogLevel.info, message, name, category, error, stackTrace);

  static void warning(String message,
          {String? name,
          LogCategory? category,
          Object? error,
          StackTrace? stackTrace}) =>
      _emit(LogLevel.warning, message, name, category, error, stackTrace);

  static void error(String message,
          {String? name,
          LogCategory? category,
          Object? error,
          StackTrace? stackTrace}) =>
      _emit(LogLevel.error, message, name, category, error, stackTrace);

  static const Map<LogLevel, int> _levels = {
    LogLevel.verbose: 300,
    LogLevel.debug: 500,
    LogLevel.info: 800,
    LogLevel.warning: 900,
    LogLevel.error: 1000,
  };

  static void _emit(LogLevel level, String message, String? name,
      LogCategory? category, Object? error, StackTrace? stackTrace) {
    final tag = category == null ? (name ?? '') : '${category.label} ${name ?? ''}';
    developer.log(
      message,
      name: tag.trim(),
      level: _levels[level]!,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
