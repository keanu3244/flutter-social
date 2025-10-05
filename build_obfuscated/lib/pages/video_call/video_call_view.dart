import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'video_call_logic.dart';
import '../../i18n/index.dart';

class t2x3i7bBnKeM extends GetView<taKDHmcsZqnp> {
  const t2x3i7bBnKeM({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            _mX0q17bvEuke(),
            Expanded(
                child: Stack(children: [_mJdGTqcHMUgQ(), _m3LeSFb98PA9()])),
          ],
        ),
      ),
    );
  }

  Widget _mX0q17bvEuke() {
    return Container(
      height: 60.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Get.back(),
            icon: Icon(Icons.arrow_back, color: Colors.white, size: 24.sp),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tfuIwebYMTlw.videoCallTitle.tr,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600),
                ),
                Obx(
                  () => Text(
                    controller.connectionStatus.value,
                    style: TextStyle(color: Colors.white70, fontSize: 12.sp),
                  ),
                ),
              ],
            ),
          ),
          Obx(
            () => controller.isLoading.value
                ? SizedBox(
                    width: 20.w,
                    height: 20.h,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _mJdGTqcHMUgQ() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // 远端视频视图
          Obx(
            () => controller.playStreamList.isNotEmpty
                ? _molIw1pdHMY(controller.playStreamList.first)
                : _m2pJorb9LTVW(tfuIwebYMTlw.waitingOpponent.tr),
          ),

          // 本地视频视图（小窗口）
          Positioned(
            top: 20.h,
            right: 20.w,
            child: Container(
              width: 120.w,
              height: 160.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(6.r),
                  child: _mBqZCjbBHcFb()),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mBqZCjbBHcFb() {
    return Obx(() {
      return controller.previewViewWidget.value ??
          Container(
            color: Colors.grey[800],
            child: Center(
              child: Text(
                tfuIwebYMTlw.preparing.tr,
                style: TextStyle(color: Colors.white54, fontSize: 12.sp),
              ),
            ),
          );
    });
  }

  Widget _molIw1pdHMY(String pSjd4HAN5lib) {
    return Obx(() {
      return controller.playViewWidget.value ??
          Container(
            color: Colors.grey[800],
            child: Center(
              child: Text(
                tfuIwebYMTlw.waitingConnection.tr,
                style: TextStyle(color: Colors.white54, fontSize: 14.sp),
              ),
            ),
          );
    });
  }

  Widget _m2pJorb9LTVW(String pF4ZFbcaphDg) {
    return Container(
      color: Colors.grey[800],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.videocam_off, color: Colors.white54, size: 48.sp),
            SizedBox(height: 8.h),
            Text(
              pF4ZFbcaphDg,
              style: TextStyle(color: Colors.white54, fontSize: 14.sp),
            ),
          ],
        ),
      ),
    );
  }

  Widget _m3LeSFb98PA9() {
    return Positioned(
      bottom: 40.h,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 摄像头开关
          Obx(
            () => _m80M01lkH2E(
              icon: controller.isCameraOn.value
                  ? Icons.videocam
                  : Icons.videocam_off,
              onTap: controller.toggleCamera,
              isEnabled: controller.isCameraOn.value,
            ),
          ),

          // 麦克风开关
          Obx(
            () => _m80M01lkH2E(
              icon: controller.isMicrophoneOn.value ? Icons.mic : Icons.mic_off,
              onTap: controller.toggleMicrophone,
              isEnabled: controller.isMicrophoneOn.value,
            ),
          ),

          // 切换摄像头
          _m80M01lkH2E(
              icon: Icons.flip_camera_ios,
              onTap: controller.switchCamera,
              isEnabled: true),

          // 加入/离开房间
          Obx(
            () => _m80M01lkH2E(
              icon: controller.isInRoom.value ? Icons.call_end : Icons.call,
              onTap: controller.isInRoom.value
                  ? controller.leaveRoom
                  : controller.joinRoom,
              isEnabled: true,
              backgroundColor:
                  controller.isInRoom.value ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _m80M01lkH2E({
    required IconData icon,
    required VoidCallback onTap,
    required bool isEnabled,
    Color? backgroundColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56.w,
        height: 56.h,
        decoration: BoxDecoration(
          color: backgroundColor ??
              (isEnabled
                  ? Colors.white.withValues(alpha: 0.9)
                  : Colors.white.withValues(alpha: 0.3)),
          borderRadius: BorderRadius.circular(28.r),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        child: Icon(
          icon,
          color: backgroundColor != null
              ? Colors.white
              : (isEnabled ? Colors.black87 : Colors.black45),
          size: 24.sp,
        ),
      ),
    );
  }
}
