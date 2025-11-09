import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../chat_state.dart';

/// 通话页-文本消息浮窗控制器：控制出现/消失与队列裁剪。
class ChatTextFloatController {
  ChatTextFloatController({
    required ChatState state,
    int maxBubbleCount = 3,
    Duration displayDuration = const Duration(seconds: 6),
    Duration exitDuration = const Duration(milliseconds: 220),
  })  : _state = state,
        _max = maxBubbleCount,
        _display = displayDuration,
        _exit = exitDuration;

  final ChatState _state;
  final int _max;
  final Duration _display;
  final Duration _exit;

  final Map<String, Timer> _displayTimers = <String, Timer>{};
  final Map<String, Timer> _exitTimers = <String, Timer>{};

  void dispose({bool clear = false}) {
    for (final t in _displayTimers.values) {
      t.cancel();
    }
    for (final t in _exitTimers.values) {
      t.cancel();
    }
    _displayTimers.clear();
    _exitTimers.clear();
    if (clear) {
      _state.chatFloatBubbles.clear();
    }
  }

  void enqueue({required String text, required bool isMine}) {
    final String id =
        'chat_float_${DateTime.now().microsecondsSinceEpoch}_${math.Random().nextInt(1000)}';
    final ChatTextFloatData data = ChatTextFloatData(
      id: id,
      text: text,
      isMine: isMine,
      visible: false,
    );
    // 裁剪到容量
    final list = _state.chatFloatBubbles;
    while (list.length >= _max) {
      final ChatTextFloatData oldest = list.first;
      _remove(oldest.id);
      if (oldest.visible) break;
    }
    list.add(data);
    _scheduleEnter(id);
    _displayTimers[id]?.cancel();
    _displayTimers[id] = Timer(_display, () => _remove(id, cancelTimer: false));
  }

  void _remove(String id, {bool cancelTimer = true}) {
    if (cancelTimer) {
      _displayTimers.remove(id)?.cancel();
    }
    final int index = _state.chatFloatBubbles.indexWhere((e) => e.id == id);
    if (index < 0) return;
    final ChatTextFloatData current = _state.chatFloatBubbles[index];
    if (!current.visible) {
      _state.chatFloatBubbles.removeAt(index);
      return;
    }
    _state.chatFloatBubbles[index] = current.copyWith(visible: false);
    _exitTimers[id]?.cancel();
    _exitTimers[id] = Timer(_exit, () {
      _exitTimers.remove(id);
      _state.chatFloatBubbles.removeWhere((e) => e.id == id);
    });
  }

  void _scheduleEnter(String id) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _setVisible(id, true));
  }

  void _setVisible(String id, bool visible) {
    final int index = _state.chatFloatBubbles.indexWhere((e) => e.id == id);
    if (index < 0) return;
    final ChatTextFloatData current = _state.chatFloatBubbles[index];
    if (current.visible == visible) return;
    _state.chatFloatBubbles[index] = current.copyWith(visible: visible);
  }
}
