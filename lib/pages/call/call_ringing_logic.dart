import 'package:get/get.dart';
import 'package:inke_1v1_demo/features/call/service/call_service.dart';
import 'package:inke_1v1_demo/features/call/domain/call_state.dart';

/// 呼叫页逻辑：转发用户动作到 CallService。
class CallRingingLogic extends GetxController {
  final CallService _call = CallService.to;

  CallService get service => _call;

  bool get isIncoming => _call.state == CallState.ringingIncoming;
  bool get isOutgoing => _call.state == CallState.ringingOutgoing;

  /// 挂断/拒接操作的 loading 状态
  final RxBool isHangupLoading = false.obs;

  /// 接听操作的 loading 状态
  final RxBool isAcceptLoading = false.obs;

  /// 摄像头偏好（在响铃页中切换，进入通话后由通话页读取该偏好）
  final RxBool cameraOnPreferred = true.obs;

  @override
  void onInit() {
    super.onInit();
    cameraOnPreferred.value = _call.current?.cameraOnPreferred ?? _call.cameraPreferredDefault;
  }

  Future<void> onAccept() async {
    if (isAcceptLoading.value) return;
    isAcceptLoading.value = true;
    try {
      await _call.answerIncoming(accepted: true);
    } finally {
      if (Get.isRegistered<CallRingingLogic>()) {
        isAcceptLoading.value = false;
      }
    }
  }

  Future<void> onRejectOrHangup() async {
    if (isHangupLoading.value) return;
    isHangupLoading.value = true;
    try {
      if (isIncoming) {
        await _call.rejectIncoming();
      } else {
        await _call.cancelOutgoing();
      }
    } finally {
      // 若页面尚未关闭再复位 loading（正常成功会关闭当前页）
      if (Get.isRegistered<CallRingingLogic>()) {
        isHangupLoading.value = false;
      }
    }
  }

  void onToggleCamera() {
    _call.toggleCameraPreferred();
    cameraOnPreferred.value = _call.current?.cameraOnPreferred ?? cameraOnPreferred.value;
  }
}
