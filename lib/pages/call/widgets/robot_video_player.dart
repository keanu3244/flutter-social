import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../features/call/service/call_service.dart';
import '../../../widgets/app_image.dart';

/// 机器人视频播放器：纯展示组件，读取 CallService 管理的 VideoPlayerController
///
/// 视频播放器由 CallService 在服务层管理，避免小窗/全屏切换时重建播放器导致视频重新加载。
class RobotVideoPlayer extends StatelessWidget {
  const RobotVideoPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final service = CallService.to;

    return Obx(() {
      final isInitialized = service.robotVideoInitialized.value;
      final controller = service.robotVideoController;

      // 未初始化或无控制器时显示占位图
      if (!isInitialized || controller == null) {
        return _buildPlaceholder(service);
      }

      return SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.cover,
          clipBehavior: Clip.hardEdge,
          child: SizedBox(
            width: controller.value.size.width,
            height: controller.value.size.height,
            child: VideoPlayer(controller),
          ),
        ),
      );
    });
  }

  Widget _buildPlaceholder(CallService service) {
    final avatar = (() {
      final p = service.peerUser?.portrait;
      if (p != null && p.trim().isNotEmpty) return p;
      return service.current?.peerAvatar ?? '';
    })();

    if (avatar.isNotEmpty) {
      return Stack(
        fit: StackFit.expand,
        children: [
          AppImage.network(
            url: avatar,
            fit: BoxFit.cover,
          ),
          // 半透明遮罩
          Container(color: const Color(0x33000000)),
          // 加载指示器
          const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              strokeWidth: 2,
            ),
          ),
        ],
      );
    }

    return Container(
      color: Colors.black,
      child: const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          strokeWidth: 2,
        ),
      ),
    );
  }
}
