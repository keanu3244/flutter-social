import 'package:logger/logger.dart';
import 'dart:developer' as dev;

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
        printTime: true,
      ),
      // Duplicate to developer.log to surface in all runners (web/IDE)
      output: MultiOutput([
        ConsoleOutput(),
        _DeveloperLogOutput(),
      ]),
    );
  }

  Logger get logger => _logger;

  // 便捷方法
  void v(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.v(message);
    if (error != null) _logger.d('Error: $error');
    if (stackTrace != null) _logger.d('StackTrace: $stackTrace');
  }

  void d(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message);
    if (error != null) _logger.d('Error: $error');
    if (stackTrace != null) _logger.d('StackTrace: $stackTrace');
  }

  void i(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.i(message);
    if (error != null) _logger.i('Error: $error');
    if (stackTrace != null) _logger.i('StackTrace: $stackTrace');
  }

  void w(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.w(message);
    if (error != null) _logger.w('Error: $error');
    if (stackTrace != null) _logger.w('StackTrace: $stackTrace');
  }

  void e(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message);
    if (error != null) _logger.e('Error: $error');
    if (stackTrace != null) _logger.e('StackTrace: $stackTrace');
  }

  void f(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    // Map fatal to the highest severity available
    _logger.wtf(message);
    if (error != null) _logger.wtf('Error: $error');
    if (stackTrace != null) _logger.wtf('StackTrace: $stackTrace');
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
      const bool debugOverride = bool.fromEnvironment('DEBUG', defaultValue: false);
      if (debugOverride) return true;
      return event.level.index >= Level.warning.index;
    }
    // 在开发环境中显示所有日志
    return true;
  }
}

// 全局实例
final AppLogger appLogger = AppLogger();
