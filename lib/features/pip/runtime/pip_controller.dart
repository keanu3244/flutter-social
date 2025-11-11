import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

enum PipCornerX { topLeft, topRight, bottomLeft, bottomRight }

/// 自研 In-App PiP 全局控制器
/// - 与第三方 pip_view 的 presentBelow/stopFloating 语义对齐
/// - 仅管理“是否浮窗 + 浮窗尺寸/角落 + 覆盖的 below Widget”，
///   不耦合业务（来电/通话等由 CallUiOverlayController 管）
class InAppPipController extends GetxService {
  static InAppPipController get to => Get.find<InAppPipController>();

  final RxBool isFloating = false.obs;
  final RxDouble floatingWidth = 124.0.obs;
  final RxDouble floatingHeight = 220.0.obs;
  final Rx<PipCornerX> corner = PipCornerX.topRight.obs;
  final Rxn<Widget> _belowOverride = Rxn<Widget>();
  final RxBool expandToFull = false.obs; // 小窗→全屏 动效开关
  final RxBool shrinkToMini = false.obs; // 全屏→小窗 动效开关
  // 下一次收缩为小窗是否“瞬时完成”（用于路由跳转时避免新页面被全屏遮挡）
  final RxBool instantShrinkOnce = false.obs;

  Widget? get belowOverride => _belowOverride.value;

  void present({Widget? below}) {
    _belowOverride.value = below;
    isFloating.value = true;
  }

  void presentBelow(Widget below) => present(below: below);

  void stopFloating() {
    isFloating.value = false;
    _belowOverride.value = null;
  }

  void setSize({double? width, double? height}) {
    if (width != null) floatingWidth.value = width;
    if (height != null) floatingHeight.value = height;
  }

  void setCorner(PipCornerX c) => corner.value = c;

  void beginExpandToFull() => expandToFull.value = true;
  void finishExpandToFull() => expandToFull.value = false;
  void beginShrinkToMini() => shrinkToMini.value = true;
  void finishShrinkToMini() => shrinkToMini.value = false;
  void markInstantShrinkOnce() => instantShrinkOnce.value = true;
}
