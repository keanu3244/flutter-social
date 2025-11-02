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
    // 保底输出到控制台，便于 Flutter 调试。
    // ignore: avoid_print
    print('[${level.name.toUpperCase()}][$tag] $rendered');
  }
}
