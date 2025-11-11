import 'package:flutter/widgets.dart';
// 方案B：使用全局 Stack 覆盖的通话层，不再需要 bringToTop 能力
import '../call_overlay_controller.dart';
import '../runtime/pip_controller.dart';

/// 路由观察者：
/// - PageRoute（页面切换）：把通话浮层置顶，确保小窗/全屏不被页面遮挡；
/// - PopupRoute（对话框/系统弹窗）：不置顶，保持弹窗在最上层；
/// - 弹窗关闭（pop PopupRoute）：恢复置顶。
class CallOverlayNavObserver extends NavigatorObserver {
  static final CallOverlayNavObserver instance = CallOverlayNavObserver._();
  CallOverlayNavObserver._();

  bool _isPopup(Route<dynamic>? route) => route is PopupRoute;
  bool _isPage(Route<dynamic>? route) => route is PageRoute;

  CallUiOverlayState? _prevForPopup;
  int _popupDepth = 0;

  void _shrinkToMiniIfFull() {
    // 将全屏通话缩到小窗，避免遮挡新页面
    try {
      final overlay = CallUiOverlayController.to;
      if (overlay.state.value == CallUiOverlayState.inCallFull ||
          overlay.state.value == CallUiOverlayState.ringingFull ||
          overlay.state.value == CallUiOverlayState.connecting) {
        // 方案B：不再瞬时收缩，直接切到小窗态，由 CallSurface 执行动画
        overlay.toPipMini();
      }
    } catch (_) {}
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (_isPage(route)) {
      // 新页面进入：若通话为全屏→瞬时缩到小窗，避免遮挡页面
      _shrinkToMiniIfFull();
    } else if (_isPopup(route)) {
      // 弹窗进入：记录并临时隐藏通话层，保证弹窗完整显示
      try {
        final overlay = CallUiOverlayController.to;
        if (_popupDepth == 0) _prevForPopup = overlay.state.value;
        _popupDepth++;
        overlay.hide();
      } catch (_) {}
    }
    // PopupRoute：不置顶，让弹窗在上
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    // 弹窗关闭后，恢复置顶
    if (_isPopup(route)) {
      // 弹窗关闭：若没有其它弹窗，恢复之前的通话层状态
      _popupDepth = (_popupDepth - 1).clamp(0, 1 << 30);
      if (_popupDepth == 0 && _prevForPopup != null) {
        try { CallUiOverlayController.to.state.value = _prevForPopup!; } catch (_) {}
        _prevForPopup = null;
      }
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (_isPage(newRoute)) {
      _shrinkToMiniIfFull();
    }
  }
}
