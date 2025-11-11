import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../features/call/service/call_service.dart';
import '../../pages/call/call_incall_logic.dart';
import '../../pages/call/widgets/remote_canvas_view.dart';
import '../../gen/assets.gen.dart';
import 'call_overlay_controller.dart';
import 'pip_service.dart';

/// 全屏通话浮层（安全版）：
/// - 不继承 GetView，不直接依赖 CallInCallLogic；
/// - 仅在需要时通过 Get.isRegistered 读取可选数据；
/// - 结束通话时不会抛出 not found。
class InCallFullSurface extends StatelessWidget {
  const InCallFullSurface({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = CallService.to;
    final topSafe = MediaQuery.of(context).padding.top;
    final bottomSafe = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 远端全屏画面（内部已做好空安全，占位兜底）
          const IgnorePointer(ignoring: true, child: RemoteCanvasView(host: CanvasHost.full)),

          // 顶部栏：左-小窗按钮，中-提示，右-计时（一个 Row 内对齐，避免错位）
          Positioned(
            left: 12.w,
            right: 12.w,
            top: topSafe + 8.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    CallPipService.to.present();
                    CallUiOverlayController.to.toPipMini();
                  },
                  child: Assets.images.facetimePipEnterOutline.image(
                    width: 24.w,
                    height: 24.w,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    cs.current?.sysTips ?? '',
                    style: TextStyle(color: Colors.white, fontSize: 12.sp),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: 8.w),
                Obx(() {
                  String text = '00:00';
                  if (Get.isRegistered<CallInCallLogic>()) {
                    final s = Get.find<CallInCallLogic>().callSeconds.value;
                    final mm = (s ~/ 60).toString().padLeft(2, '0');
                    final ss = (s % 60).toString().padLeft(2, '0');
                    text = '$mm:$ss';
                  }
                  return _timeBox(text);
                }),
              ],
            ),
          ),

          // 底部：挂断按钮（SafeArea 内居中）
          Positioned(
            left: 0,
            right: 0,
            bottom: bottomSafe + 24.h,
            child: Center(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () async {
                  await CallService.to.hangup();
                },
                child: Assets.images.facetimeCallEnd.image(
                  width: 48.w,
                  height: 48.w,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _timeBox(String t) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(t, style: TextStyle(color: Colors.white, fontSize: 12.sp)),
    );
  }
}
