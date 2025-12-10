import '../../../core/logger/app_logger.dart';

enum SocketLogLevel { debug, info, warning, error }

typedef SocketLogSink =
    void Function(SocketLogLevel level, String tag, String message);

class SocketLogger {
  SocketLogger._();

  static final SocketLogger shared = SocketLogger._();

  SocketLogSink? delegate;
  SocketLogLevel minimumLevel = SocketLogLevel.debug;

  void log(
    SocketLogLevel level,
    String tag,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (level.index < minimumLevel.index) {
      return;
    }
    final rendered = error == null
        ? message
        : '$message | error=$error stack=$stackTrace';
    delegate?.call(level, tag, rendered);
    // 统一使用 appLogger 输出，避免直接使用 print
    switch (level) {
      case SocketLogLevel.debug:
        appLogger.logger.d('[$tag] $rendered');
        break;
      case SocketLogLevel.info:
        appLogger.logger.i('[$tag] $rendered');
        break;
      case SocketLogLevel.warning:
        appLogger.logger.w('[$tag] $rendered');
        break;
      case SocketLogLevel.error:
        appLogger.logger.e('[$tag] $rendered');
        break;
    }
  }
}
