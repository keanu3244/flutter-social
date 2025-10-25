import 'dart:developer' as dev;

import 'package:logger/logger.dart';

class AppLogger {
  static final AppLogger _instance = AppLogger._();
  factory AppLogger() => _instance;

  late final Logger _logger;

  AppLogger._() {
    _logger = Logger(
      // Ensure logs appear in all modes based on our policy
      filter: _AppLogFilter(),
      // Human‑readable pretty output
      printer: PrettyPrinter(
        methodCount: 1,
        errorMethodCount: 5,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
      ),
      // Duplicate to developer.log to surface in all runners (web/IDE)
      output: MultiOutput([ConsoleOutput(), _DeveloperLogOutput()]),
    );
  }

  Logger get logger => _logger;

  // 便捷方法
  void v(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _log(Level.trace, message, error, stackTrace);

  void d(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _log(Level.debug, message, error, stackTrace);

  void i(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _log(Level.info, message, error, stackTrace);

  void w(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _log(Level.warning, message, error, stackTrace);

  void e(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _log(Level.error, message, error, stackTrace);

  void f(dynamic message, [dynamic error, StackTrace? stackTrace]) =>
      _log(Level.fatal, message, error, stackTrace);

  void _log(
    Level level,
    dynamic message, [
    dynamic error,
    StackTrace? stackTrace,
  ]) {
    _logger.log(level, message, error: error, stackTrace: stackTrace);
  }
}

class _DeveloperLogOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (final line in event.lines) {
      dev.log(line, name: 'AppLogger');
    }
  }
}

class _AppLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    // 在生产环境中：默认仅显示警告及以上；可用 DEBUG=true 放开
    if (const bool.fromEnvironment('dart.vm.product')) {
      const bool debugOverride = bool.fromEnvironment(
        'DEBUG',
        defaultValue: false,
      );
      if (debugOverride) return true;
      return event.level.index >= Level.warning.index;
    }
    // 在开发环境中显示所有日志
    return true;
  }
}

// 全局实例
final AppLogger appLogger = AppLogger();
