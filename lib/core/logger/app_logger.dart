import 'dart:developer' as dev;

import 'package:logger/logger.dart';

class AppLogger {
  static final AppLogger _instance = AppLogger._();
  factory AppLogger() => _instance;

  late final Logger _logger;
  late final _AppLogFilter _filter;

  AppLogger._() {
    _filter = _AppLogFilter();
    _logger = Logger(
      // Ensure logs appear in all modes based on our policy
      filter: _filter,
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

  /// 检查指定级别的日志是否会被输出
  /// 用于在构建复杂日志内容之前进行前置检查，避免无效计算
  bool isLoggable(Level level) => _filter.isLoggable(level);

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
  // 缓存环境判断结果，避免重复计算
  static const bool _isProduction = bool.fromEnvironment('dart.vm.product');
  static const bool _debugOverride = bool.fromEnvironment('DEBUG', defaultValue: false);

  @override
  bool shouldLog(LogEvent event) => isLoggable(event.level);

  /// 检查指定级别是否可输出日志
  bool isLoggable(Level level) {
    // 在生产环境中：默认仅显示警告及以上；可用 DEBUG=true 放开
    if (_isProduction) {
      if (_debugOverride) return true;
      return level.index >= Level.warning.index;
    }
    // 在开发环境中显示所有日志
    return true;
  }
}

// 全局实例
final AppLogger appLogger = AppLogger();
