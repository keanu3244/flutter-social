import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import '../log/socket_logger.dart';
import '../manager/socket_packet_callback_manager.dart';
import '../packet/socket_packet.dart';
import 'socket_reader.dart';

abstract class SocketConnectorDelegate {
  void socketDidConnect(SocketConnector connector);

  void socketDidDisconnect(SocketConnector connector, [Object? error]);

  void socketDidReceivePacket(SocketConnector connector, SocketPacket packet);
}

class SocketConnector {
  SocketConnector({required int timeoutSeconds})
    : _timeoutSeconds = timeoutSeconds {
    _reader = SocketPacketReader(onPacket: _handlePacket);
  }

  final SocketPacketCallbackManager _callbackManager =
      SocketPacketCallbackManager();
  late final SocketPacketReader _reader;

  SocketConnectorDelegate? delegate;

  Socket? _socket;
  StreamSubscription<Uint8List>? _subscription;
  bool _isConnecting = false;
  int _timeoutSeconds;

  bool get isConnected => _socket != null;

  void updateTimeout(int seconds) {
    _timeoutSeconds = seconds;
    if (isConnected) {
      _callbackManager.start(timeoutSeconds: seconds);
    }
  }

  Future<void> connect({
    required String host,
    required int port,
    required Duration timeout,
  }) async {
    if (_socket != null || _isConnecting) {
      SocketLogger.shared.log(
        SocketLogLevel.warning,
        'SocketConnector',
        'Connect called while socket exists',
      );
      return;
    }
    _isConnecting = true;
    try {
      final socket = await Socket.connect(host, port, timeout: timeout);
      _socket = socket;
      _subscription = socket.listen(
        _reader.addData,
        onError: (Object error, StackTrace stackTrace) {
          SocketLogger.shared.log(
            SocketLogLevel.error,
            'SocketConnector',
            'Socket stream error',
            error: error,
            stackTrace: stackTrace,
          );
          disconnect(error: error);
        },
        onDone: () => disconnect(),
        cancelOnError: true,
      );
      _callbackManager.start(timeoutSeconds: _timeoutSeconds);
      delegate?.socketDidConnect(this);
    } on Object catch (error, stackTrace) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'SocketConnector',
        'Connect failed',
        error: error,
        stackTrace: stackTrace,
      );
      disconnect(error: error);
      rethrow;
    } finally {
      _isConnecting = false;
    }
  }

  void disconnect({Object? error}) {
    _subscription?.cancel();
    _subscription = null;
    _socket?.destroy();
    _socket = null;
    _reader.reset();
    _callbackManager.stop();
    _callbackManager.removeAllObjects();
    delegate?.socketDidDisconnect(this, error);
  }

  void sendPacket(SocketPacket packet, {SocketPacketCallback? callback}) {
    final socket = _socket;
    // 启动早期或断连瞬间可能出现未连接即发送的竞态，这里做保护：
    // 1) 不再抛出异常避免干扰上层；
    // 2) 若提供了回调，立即以超时形式回调，保持调用方语义一致；
    // 3) 记录一条 warning 便于后续排查。
    if (socket == null) {
      SocketLogger.shared.log(
        SocketLogLevel.warning,
        'SocketConnector',
        'sendPacket called while socket is not connected, seq=${packet.sequence}',
      );
      if (callback != null) {
        try {
          callback(SocketPacketTimeout(sequence: packet.sequence));
        } catch (error, stackTrace) {
          SocketLogger.shared.log(
            SocketLogLevel.error,
            'SocketConnector',
            'Callback threw on immediate-timeout for seq=${packet.sequence}',
            error: error,
            stackTrace: stackTrace,
          );
        }
      }
      return;
    }
    if (callback != null) {
      _callbackManager.setCallback(packet.sequence, callback);
    }
    final bytes = packet.toBytes();
    SocketLogger.shared.log(
      SocketLogLevel.debug,
      'SocketConnector',
      'sendPacket seq=${packet.sequence} len=${bytes.length}',
    );
    socket.add(bytes);
  }

  void _handlePacket(SocketPacket packet) {
    _callbackManager.executeCallback(packet.sequence, packet);
    delegate?.socketDidReceivePacket(this, packet);
  }
}
