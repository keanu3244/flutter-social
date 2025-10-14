import 'dart:collection';

import '../log/socket_logger.dart';
import '../service/socket_listener.dart';
import '../service/socket_send_message_result.dart';

class SocketCallbackManager implements SocketListener {
  final Set<SocketListener> _listeners =
      LinkedHashSet<SocketListener>(equals: identical);

  void addSocketListener(SocketListener listener) {
    _listeners.add(listener);
  }

  void removeSocketListener(SocketListener listener) {
    _listeners.remove(listener);
  }

  Iterable<SocketListener> get listeners => List.unmodifiable(_listeners);

  void _safeForEach(void Function(SocketListener listener) visitor) {
    final snapshot = List<SocketListener>.from(_listeners);
    for (final listener in snapshot) {
      try {
        visitor(listener);
      } catch (error, stackTrace) {
        SocketLogger.shared.log(
          SocketLogLevel.error,
          'SocketCallbackManager',
          'Listener callback threw',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  @override
  void connectionDidConnect() {
    _safeForEach((listener) => listener.connectionDidConnect());
  }

  @override
  void connectionDidDisConnect() {
    _safeForEach((listener) => listener.connectionDidDisConnect());
  }

  @override
  void connectionHandshakeSuccess() {
    _safeForEach((listener) => listener.connectionHandshakeSuccess());
  }

  @override
  void connectionLoginSuccess() {
    _safeForEach((listener) => listener.connectionLoginSuccess());
  }

  @override
  void connectionDidReceiveHeartbeat() {
    _safeForEach((listener) => listener.connectionDidReceiveHeartbeat());
  }

  @override
  void connectionDidReceiveMessage(
    int msgType,
    SocketSendMessageResult result,
  ) {
    _safeForEach(
      (listener) => listener.connectionDidReceiveMessage(msgType, result),
    );
  }

  @override
  void connectionDidReceivePayload(Map<String, dynamic> payload) {
    _safeForEach(
      (listener) => listener.connectionDidReceivePayload(payload),
    );
  }

  @override
  void connectionDidJoinGroupSuccess() {
    _safeForEach(
      (listener) => listener.connectionDidJoinGroupSuccess(),
    );
  }

  @override
  void connectionDidLeaveGroupSuccess() {
    _safeForEach(
      (listener) => listener.connectionDidLeaveGroupSuccess(),
    );
  }
}
