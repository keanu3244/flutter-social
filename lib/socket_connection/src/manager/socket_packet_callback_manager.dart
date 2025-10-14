import 'dart:collection';

import '../log/socket_logger.dart';
import '../packet/socket_packet.dart';
import 'timer_scheduler.dart';

typedef SocketPacketCallback = void Function(SocketPacket packet);

class SocketPacketCallbackInfo {
  SocketPacketCallbackInfo({
    required this.seq,
    required this.callback,
    DateTime? requestTime,
  }) : requestTime = requestTime ?? DateTime.now();

  final int seq;
  final SocketPacketCallback callback;
  final DateTime requestTime;
}

class SocketPacketCallbackManager implements TimerSchedulerListener {
  final Map<int, SocketPacketCallbackInfo> _callbacks =
      HashMap<int, SocketPacketCallbackInfo>();

  bool _listening = false;
  int _timeoutSeconds = 15;

  void start({required int timeoutSeconds}) {
    _timeoutSeconds = timeoutSeconds;
    if (_listening) return;
    _listening = true;
    TimerScheduler.shared.add(this, const Duration(seconds: 1));
    TimerScheduler.shared.start();
  }

  void stop() {
    if (!_listening) return;
    _listening = false;
    TimerScheduler.shared.remove(this);
    _callbacks.clear();
  }

  void setCallback(int seq, SocketPacketCallback callback) {
    _callbacks[seq] = SocketPacketCallbackInfo(seq: seq, callback: callback);
  }

  SocketPacketCallbackInfo? getCallback(int seq) => _callbacks[seq];

  void executeCallback(int seq, SocketPacket packet) {
    final info = _callbacks.remove(seq);
    if (info == null) {
      return;
    }
    try {
      info.callback(packet);
    } catch (error, stackTrace) {
      SocketLogger.shared.log(
        SocketLogLevel.error,
        'SocketPacketCallbackManager',
        'Callback threw on seq=$seq',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void removeCallback(int seq) {
    _callbacks.remove(seq);
  }

  void removeAllObjects() {
    _callbacks.clear();
  }

  @override
  void handleTimedTask(Duration interval) {
    final now = DateTime.now();
    final timeoutSeconds = _timeoutSeconds;
    if (timeoutSeconds <= 0) {
      return;
    }
    final timedOut = <int>[];
    _callbacks.forEach((seq, info) {
      final elapsed = now.difference(info.requestTime);
      if (elapsed.inSeconds >= timeoutSeconds) {
        timedOut.add(seq);
      }
    });
    for (final seq in timedOut) {
      final info = _callbacks.remove(seq);
      if (info == null) {
        continue;
      }
      info.callback(
        SocketPacketTimeout(sequence: seq),
      );
    }
  }
}
