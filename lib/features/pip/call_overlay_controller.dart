import 'package:get/get.dart';

enum CallUiOverlayState { hidden, ringingFull, inCallFull, pipMini, connecting }

class CallUiOverlayController extends GetxService {
  static CallUiOverlayController get to => Get.find<CallUiOverlayController>();

  final Rx<CallUiOverlayState> state = CallUiOverlayState.hidden.obs;
  CallUiOverlayState? _lastFullState;

  bool get isVisible => state.value != CallUiOverlayState.hidden;
  bool get isPip => state.value == CallUiOverlayState.pipMini;

  void showRinging() => state.value = CallUiOverlayState.ringingFull;
  void showInCallFull() => state.value = CallUiOverlayState.inCallFull;
  void toPipMini() {
    // 记录进入小窗前的全屏来源（呼叫/通话/连接中）
    if (state.value == CallUiOverlayState.ringingFull ||
        state.value == CallUiOverlayState.inCallFull ||
        state.value == CallUiOverlayState.connecting) {
      _lastFullState = state.value;
    }
    state.value = CallUiOverlayState.pipMini;
  }

  void hide() => state.value = CallUiOverlayState.hidden;

  /// 从小窗返回全屏：按进入小窗前的全屏来源恢复（呼叫/通话/连接中）。
  void backFromPip() {
    switch (_lastFullState) {
      case CallUiOverlayState.ringingFull:
        state.value = CallUiOverlayState.ringingFull;
        break;
      case CallUiOverlayState.connecting:
        state.value = CallUiOverlayState.connecting;
        break;
      case CallUiOverlayState.inCallFull:
        state.value = CallUiOverlayState.inCallFull;
        break;
      default:
        // 兜底：进入通话全屏
        state.value = CallUiOverlayState.inCallFull;
        break;
    }
  }

  /// 当处于小窗时，用于提示“返回全屏后应呈现的状态”（连接中/通话中等）。
  /// - 若当前在小窗：仅刷新 `_lastFullState`，不改变可见状态。
  /// - 若当前不在小窗：直接切换到传入的全屏状态。
  void setFullStateHint(CallUiOverlayState fullState) {
    if (state.value == CallUiOverlayState.pipMini) {
      _lastFullState = fullState;
    } else {
      state.value = fullState;
    }
  }
}
