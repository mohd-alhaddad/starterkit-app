import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Tiny wrapper around `dart:developer.log` so log calls are uniform across
/// the app. Production builds (release mode) silence everything below
/// [LogLevel.warning] by default — flip [debugAlwaysLog] if you want full
/// noise on a staging build.
///
/// Pattern:
///
///   AppLogger.d('auth', 'login submit: $identifier');
///   AppLogger.w('dio', '401 on /me, refreshing token');
///   AppLogger.e('payments', 'checkout failed', error: e, stackTrace: st);
enum LogLevel { debug, info, warning, error }

class AppLogger {
  AppLogger._();

  /// Override to silence/enable in custom builds. Defaults to verbose in
  /// debug, warnings + errors only in release.
  static bool debugAlwaysLog = false;

  static void d(String tag, Object? message) =>
      _log(LogLevel.debug, tag, message);
  static void i(String tag, Object? message) =>
      _log(LogLevel.info, tag, message);
  static void w(String tag, Object? message) =>
      _log(LogLevel.warning, tag, message);
  static void e(
    String tag,
    Object? message, {
    Object? error,
    StackTrace? stackTrace,
  }) =>
      _log(LogLevel.error, tag, message, error: error, stackTrace: stackTrace);

  static void _log(
    LogLevel level,
    String tag,
    Object? message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!kDebugMode && !debugAlwaysLog && level.index < LogLevel.warning.index) {
      return;
    }
    developer.log(
      '${message ?? ''}',
      name: 'starterkit/$tag',
      level: _toIntLevel(level),
      error: error,
      stackTrace: stackTrace,
    );
  }

  static int _toIntLevel(LogLevel level) {
    // Map to `package:logging` levels so DevTools color-codes them.
    switch (level) {
      case LogLevel.debug:
        return 500;
      case LogLevel.info:
        return 800;
      case LogLevel.warning:
        return 900;
      case LogLevel.error:
        return 1000;
    }
  }
}
