import '../log/socket_logger.dart';
import '../manager/socket_manager.dart';
import '../manager/socket_manager_delegate.dart';
import 'socket_error.dart';
import 'socket_listener.dart';
import 'socket_send_message_result.dart';
import 'socket_service_config.dart';

typedef SocketLifecycleCallback = void Function(
  int code,
  String? message,
  Map<String, dynamic>? payload,
);

class SocketService implements SocketManagerDelegate {
  SocketService._internal() {
    _manager.delegate = this;
  }

  static final SocketService shared = SocketService._internal();

  factory SocketService() => shared;

  final SocketManager _manager = SocketManager();

  final Set<SocketListener> _listeners = <SocketListener>{};

  final SocketServiceConfig config = SocketServiceConfig();

  int uid = 0;

  SocketLifecycleCallback? _startCallback;
  SocketLifecycleCallback? _stopCallback;

  void addSocketListener(SocketListener listener) {
    _listeners.add(listener);
    _manager.addSocketListener(listener);
  }

  void removeSocketListener(SocketListener listener) {
    _listeners.remove(listener);
    _manager.removeSocketListener(listener);
  }

  Future<void> start({
    required int userId,
    SocketLifecycleCallback? completion,
  }) async {
    if (userId <= 0) {
      completion?.call(-1, 'uid cannot be zero', null);
      return;
    }
    _startCallback = completion;
    uid = userId;
    await _manager.start();
  }

  Future<void> stop({SocketLifecycleCallback? completion}) async {
    _stopCallback = completion;
    await _manager.stop();
  }

  bool isConnectionAvailable() {
    return _manager.isConnectionAvailable;
  }

  void sendMessage({
    required int cmdType,
    required Map<String, dynamic> payload,
    void Function(SocketSendMessageResult result)? completion,
  }) {
    if (!isConnectionAvailable()) {
      completion?.call(
        const SocketSendMessageResult(
          respCode: SocketError.sendFailedBeforeLogin,
        ),
      );
      return;
    }
    _manager.sendMessage(
      cmdType: cmdType,
      payload: payload,
      completion: completion,
    );
  }

  void requestJoinGroup(String groupId) {
    _manager.requestJoinGroup(groupId);
  }

  void requestLeaveGroup(String groupId) {
    _manager.requestLeaveGroup(groupId);
  }

  Future<void> dispose() async {
    await _manager.dispose();
    _listeners.clear();
    _startCallback = null;
    _stopCallback = null;
  }

  // MARK: SocketManagerDelegate

  @override
  void onManagerConnectionAvailable() {
    _startCallback?.call(0, null, null);
    _startCallback = null;
  }

  @override
  void onManagerConnectionClosed([int code = 0, String? reason]) {
    _stopCallback?.call(code, reason, null);
    _stopCallback = null;
  }

  @override
  int getHeartbeatIntervalSeconds() {
    return config.heartbeatIntervalSeconds;
  }

  @override
  int getTimeoutSeconds() {
    return config.timeoutSeconds;
  }

  @override
  String getHost() {
    return config.host;
  }

  @override
  int getPort() {
    return config.port;
  }

  @override
  int getUid() {
    return uid;
  }

  @override
  void onManagerError(int code, String message) {
    SocketLogger.shared.log(
      SocketLogLevel.error,
      'SocketService',
      'Manager error code=$code message=$message',
    );
    _startCallback?.call(code, message, null);
    _startCallback = null;
  }
}
