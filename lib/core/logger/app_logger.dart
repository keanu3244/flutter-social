import 'package:logger/logger.dart';

class AppLogger {
  static final AppLogger _instance = AppLogger._();
  factory AppLogger() => _instance;

  late final Logger _logger;

  AppLogger._() {
    _logger = Logger(
      // filter: _AppLogFilter(),
      // printer: PrettyPrinter(
      //   methodCount: 2,
      //   errorMethodCount: 8,
      //   lineLength: 120,
      //   colors: true,
      //   printEmojis: true,
      //   printTime: true,
      // ),
    );
  }

  Logger get logger => _logger;

  // 便捷方法
  void v(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.d(message);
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
    _logger.e(message);
    if (error != null) _logger.e('Error: $error');
    if (stackTrace != null) _logger.e('StackTrace: $stackTrace');
  }
}

class _AppLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    // 在生产环境中只显示警告和错误
    if (const bool.fromEnvironment('dart.vm.product')) {
      return event.level.index >= Level.warning.index;
    }
    // 在开发环境中显示所有日志
    return true;
  }
}

// 全局实例
final AppLogger appLogger = AppLogger();
