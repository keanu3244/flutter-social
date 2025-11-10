import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'video_call_logic.dart';
import '../../i18n/index.dart';

class VideoCallView extends GetView<VideoCallLogic> {
  const VideoCallView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: Stack(
                children: [_buildVideoArea(), _buildBottomControls()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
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
                  TranslationKeys.videoCallTitle.tr,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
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
                    child: CircularProgressIndicator(
                      strokeWidth: 2.w,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoArea() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // 远端视频视图
          Obx(
            () => controller.playStreamList.isNotEmpty
                ? _buildRemoteVideoView(controller.playStreamList.first)
                : _buildPlaceholderView(TranslationKeys.waitingOpponent.tr),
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
                border: Border.all(color: Colors.white, width: 2.w),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6.r),
                child: _buildLocalVideoView(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocalVideoView() {
    return Obx(() {
      return controller.previewViewWidget.value ??
          Container(
            color: Colors.grey[800],
            child: Center(
              child: Text(
                TranslationKeys.preparing.tr,
                style: TextStyle(color: Colors.white54, fontSize: 12.sp),
              ),
            ),
          );
    });
  }

  Widget _buildRemoteVideoView(String streamID) {
    return Obx(() {
      return controller.playViewWidget.value ??
          Container(
            color: Colors.grey[800],
            child: Center(
              child: Text(
                TranslationKeys.waitingConnection.tr,
                style: TextStyle(color: Colors.white54, fontSize: 14.sp),
              ),
            ),
          );
    });
  }

  Widget _buildPlaceholderView(String text) {
    return Container(
      color: Colors.grey[800],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.videocam_off, color: Colors.white54, size: 48.sp),
            SizedBox(height: 8.h),
            Text(
              text,
              style: TextStyle(color: Colors.white54, fontSize: 14.sp),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    return Positioned(
      bottom: 40.h,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 摄像头开关
          Obx(
            () => _buildControlButton(
              icon: controller.isCameraOn.value
                  ? Icons.videocam
                  : Icons.videocam_off,
              onTap: controller.toggleCamera,
              isEnabled: controller.isCameraOn.value,
            ),
          ),

          // 麦克风开关
          Obx(
            () => _buildControlButton(
              icon: controller.isMicrophoneOn.value ? Icons.mic : Icons.mic_off,
              onTap: controller.toggleMicrophone,
              isEnabled: controller.isMicrophoneOn.value,
            ),
          ),

          // 切换摄像头
          _buildControlButton(
            icon: Icons.flip_camera_ios,
            onTap: controller.switchCamera,
            isEnabled: true,
          ),

          // 加入/离开房间
          Obx(
            () => _buildControlButton(
              icon: controller.isInRoom.value ? Icons.call_end : Icons.call,
              onTap: controller.isInRoom.value
                  ? controller.leaveRoom
                  : controller.joinRoom,
              isEnabled: true,
              backgroundColor: controller.isInRoom.value
                  ? Colors.red
                  : Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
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
          color:
              backgroundColor ??
              (isEnabled
                  ? Colors.white.withValues(alpha: 0.9)
                  : Colors.white.withValues(alpha: 0.3)),
          borderRadius: BorderRadius.circular(28.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8.r,
              offset: Offset(0, 2.h),
            ),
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
