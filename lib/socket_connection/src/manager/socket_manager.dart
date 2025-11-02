import 'dart:async';

import 'package:flutter/widgets.dart';

import '../log/socket_logger.dart';
import '../network/network_monitor.dart';
import '../packet/json_packet_manager.dart';
import '../packet/packet_constants.dart';
import '../packet/socket_packet.dart';
import '../packet/socket_packet_json.dart';
import '../service/socket_error.dart';
import '../service/socket_listener.dart';
import '../service/socket_send_message_result.dart';
import 'packet_manager_protocol.dart';
import 'socket_callback_manager.dart';
import 'socket_manager_delegate.dart';
import 'timer_scheduler.dart';

class SocketManager
    with WidgetsBindingObserver
    implements PacketManagerDelegate, SocketListener, TimerSchedulerListener {
  SocketManager()
    : _callbackManager = SocketCallbackManager(),
      _networkMonitor = NetworkMonitor() {
    WidgetsBinding.instance.addObserver(this);
    _networkMonitor.onAvailabilityChanged = _handleNetworkAvailability;
    unawaited(_networkMonitor.startMonitoring());
  }

  final SocketCallbackManager _callbackManager;
  final NetworkMonitor _networkMonitor;

  PacketManagerProtocol? _packetManager;
  SocketManagerDelegate? delegate;

  ConnectStatus _status = ConnectStatus.none;
  bool _started = false;
  bool _isBackground = false;
  bool _shouldRestartOnForeground = false;
  bool _isRestarting = false;
  int _loginRetryTimes = 0;
  Timer? _reconnectTimer;

  bool get isConnectionAvailable => _status == ConnectStatus.logined;

  void addSocketListener(SocketListener listener) {
    _callbackManager.addSocketListener(listener);
  }

  void removeSocketListener(SocketListener listener) {
    _callbackManager.removeSocketListener(listener);
  }

  Future<void> start() async {
    if (_started) {
      delegate?.onManagerError(-1, 'start called repeatedly');
      return;
    }
    final uid = delegate?.getUid() ?? 0;
    if (uid <= 0) {
      delegate?.onManagerError(-1, 'uid cannot be zero');
      return;
    }
    _started = true;
    _status = ConnectStatus.none;
    _loginRetryTimes = 0;
    _setupPacketManager();
    _registerTimers();
    await _connect();
  }

  Future<void> stop({bool notifyDelegate = true}) async {
    if (!_started) {
      return;
    }
    _started = false;
    _status = ConnectStatus.none;
    _loginRetryTimes = 0;
    if (notifyDelegate) {
      _shouldRestartOnForeground = false;
    }
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _unregisterTimers();
    await _packetManager?.disconnect();
    if (_packetManager is JsonPacketManager) {
      (_packetManager as JsonPacketManager).dispose();
    }
    _packetManager = null;
    if (notifyDelegate) {
      delegate?.onManagerConnectionClosed();
    }
  }

  Future<void> dispose() async {
    WidgetsBinding.instance.removeObserver(this);
    await _networkMonitor.stopMonitoring();
    await stop(notifyDelegate: false);
    for (final listener in List<SocketListener>.from(
      _callbackManager.listeners,
    )) {
      _callbackManager.removeSocketListener(listener);
    }
  }

  void sendMessage({
    required int cmdType,
    required Map<String, dynamic> payload,
    void Function(SocketSendMessageResult result)? completion,
  }) {
    if (!isConnectionAvailable) {
      completion?.call(
        const SocketSendMessageResult(
          respCode: SocketError.sendFailedBeforeLogin,
        ),
      );
      return;
    }
    _packetManager?.sendMessageWithCallback(
      type: cmdType,
      dict: payload,
      completion: (SocketPacket packet) {
        if (packet is! SocketPacketJson) {
          completion?.call(
            const SocketSendMessageResult(respCode: SocketError.unknown),
          );
          return;
        }
        completion?.call(
          SocketSendMessageResult(
            respCode: packet.responseCode == ResCodeType.success.rawValue
                ? SocketError.success
                : SocketError.unknown,
            responseDict: packet.responseDict,
          ),
        );
      },
    );
  }

  void requestJoinGroup(String groupId) {
    _packetManager?.requestJoinGroup(groupId);
  }

  void requestLeaveGroup(String groupId) {
    _packetManager?.requestLeaveGroup(groupId);
  }

  // MARK: - Internal

  void _setupPacketManager() {
    if (_packetManager is JsonPacketManager) {
      (_packetManager as JsonPacketManager).dispose();
    }
    final timeout = delegate?.getTimeoutSeconds() ?? 15;
    final manager = JsonPacketManager(timeoutSeconds: timeout);
    manager.setListener(this);
    manager.setDelegate(this);
    _packetManager = manager;
  }

  Future<void> _connect() async {
    if (!_started) {
      return;
    }
    try {
      await _packetManager?.connect();
    } catch (error, stackTrace) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'SocketManager',
        'Failed to connect',
        error: error,
        stackTrace: stackTrace,
      );
      _scheduleReconnect();
    }
  }

  void _handleNetworkAvailability(bool available) {
    if (available) {
      if (_shouldRestartOnForeground && !_started && !_isBackground) {
        _shouldRestartOnForeground = false;
        unawaited(start());
      }
    } else {
      if (_started) {
        _shouldRestartOnForeground = true;
        unawaited(stop(notifyDelegate: false));
      }
    }
  }

  void _registerTimers() {
    final heartbeatInterval = delegate?.getHeartbeatIntervalSeconds() ?? 0;
    if (heartbeatInterval > 0) {
      TimerScheduler.shared.add(this, Duration(seconds: heartbeatInterval));
    }
    TimerScheduler.shared.add(this, const Duration(seconds: 30));
  }

  void _unregisterTimers() {
    TimerScheduler.shared.remove(this);
  }

  void _scheduleReconnect({Duration delay = const Duration(seconds: 3)}) {
    if (!_started || _isBackground) {
      return;
    }
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(delay, () {
      _reconnectTimer = null;
      unawaited(_restartConnection());
    });
  }

  Future<void> _restartConnection() async {
    if (!_started || _isRestarting) {
      return;
    }
    _isRestarting = true;
    try {
      await _packetManager?.disconnect();
      _setupPacketManager();
      await _connect();
    } finally {
      _isRestarting = false;
    }
  }

  // MARK: - PacketManagerDelegate

  @override
  void socketDidReceiveMessage(int msgType, SocketPacket packet) {
    _callbackManager.connectionDidReceiveMessage(
      msgType,
      SocketSendMessageResult(
        respCode: packet.responseCode == ResCodeType.success.rawValue
            ? SocketError.success
            : SocketError.unknown,
        responseDict: packet.responseDict,
      ),
    );
  }

  @override
  void socketDidReceiveRawMessage(int seq, int ret) {}

  @override
  void socketDidReceiveError(SocketPacketError error) {
    switch (error) {
      case SocketPacketError.needHandshake:
        _loginRetryTimes = 0;
        unawaited(_restartConnection());
        break;
      case SocketPacketError.needLogin:
        if (_loginRetryTimes > 6) {
          _loginRetryTimes = 0;
          unawaited(_restartConnection());
        } else {
          _status = ConnectStatus.handshaked;
          _loginRetryTimes += 1;
          _packetManager?.sendLoginMessage();
        }
        break;
      case SocketPacketError.none:
        break;
      case SocketPacketError.other:
        delegate?.onManagerError(-2, 'Socket packet error');
        break;
    }
  }

  // MARK: - SocketListener

  @override
  void connectionDidConnect() {
    _status = ConnectStatus.connected;
    _callbackManager.connectionDidConnect();
    _packetManager?.sendHandshakeMessage();
  }

  @override
  void connectionDidDisConnect() {
    _status = ConnectStatus.none;
    _callbackManager.connectionDidDisConnect();
    if (_started && !_isBackground) {
      _scheduleReconnect();
    }
  }

  @override
  void connectionHandshakeSuccess() {
    _status = ConnectStatus.handshaked;
    _callbackManager.connectionHandshakeSuccess();
    _packetManager?.sendLoginMessage();
  }

  @override
  void connectionLoginSuccess() {
    _status = ConnectStatus.logined;
    _loginRetryTimes = 0;
    _callbackManager.connectionLoginSuccess();
    _packetManager?.sendHeartbeatMessage();
    delegate?.onManagerConnectionAvailable();
  }

  @override
  void connectionDidReceiveHeartbeat() {
    _callbackManager.connectionDidReceiveHeartbeat();
  }

  @override
  void connectionDidReceiveMessage(
    int msgType,
    SocketSendMessageResult result,
  ) {
    _callbackManager.connectionDidReceiveMessage(msgType, result);
  }

  @override
  void connectionDidReceivePayload(Map<String, dynamic> payload) {
    _callbackManager.connectionDidReceivePayload(payload);
  }

  @override
  void connectionDidJoinGroupSuccess() {
    _callbackManager.connectionDidJoinGroupSuccess();
  }

  @override
  void connectionDidLeaveGroupSuccess() {
    _callbackManager.connectionDidLeaveGroupSuccess();
  }

  // MARK: - TimerSchedulerListener

  @override
  void handleTimedTask(Duration interval) {
    if (!_started || _isBackground) {
      return;
    }
    final heartbeatInterval = delegate?.getHeartbeatIntervalSeconds() ?? 0;
    if (heartbeatInterval > 0 && interval.inSeconds == heartbeatInterval) {
      if (_status == ConnectStatus.logined) {
        _packetManager?.sendHeartbeatMessage();
      }
    } else if (interval.inSeconds == 30 && !isConnectionAvailable) {
      _scheduleReconnect(delay: Duration.zero);
    }
  }

  // MARK: - WidgetsBindingObserver

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _isBackground = false;
        if (_shouldRestartOnForeground) {
          _shouldRestartOnForeground = false;
          unawaited(start());
        }
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
        _isBackground = true;
        if (_started) {
          _shouldRestartOnForeground = true;
          unawaited(stop(notifyDelegate: false));
        }
        break;
      case AppLifecycleState.detached:
        break;
      case AppLifecycleState.hidden:
        break;
    }
  }
}
