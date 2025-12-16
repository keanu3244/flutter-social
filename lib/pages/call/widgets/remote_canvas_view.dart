import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../call_incall_logic.dart';
import 'dart:ui';
import '../../../features/call/service/call_service.dart';
import '../../../features/pip/call_overlay_controller.dart';
import '../../../widgets/app_image.dart';
import 'robot_video_player.dart';

/// 用于在不同宿主（全屏/小窗）之间迁移 ZEGO 远端画布，确保同一时刻只有一个画布实例。
/// 机器人通话时使用 HLS 视频播放器替代 ZEGO 画布。
class RemoteCanvasView extends StatefulWidget {
  final CanvasHost host;
  const RemoteCanvasView({super.key, required this.host});

  @override
  State<RemoteCanvasView> createState() => _RemoteCanvasViewState();
}

class _RemoteCanvasViewState extends State<RemoteCanvasView> {
  @override
  void initState() {
    super.initState();
    _attach();
  }

  @override
  void didUpdateWidget(covariant RemoteCanvasView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.host != widget.host) {
      _attach();
    }
  }

  Future<void> _attach() async {
    // 机器人通话不需要 ZEGO 画布挂载
    final session = CallService.to.current;
    if (session?.isRobotCall == true) return;
    // 结束通话或关闭浮层时，CallInCallLogic 可能已被释放；此处需判空
    if (!Get.isRegistered<CallInCallLogic>()) return;
    final logic = Get.find<CallInCallLogic>();
    await logic.attachRemoteTo(widget.host);
  }

  @override
  Widget build(BuildContext context) {
    // 使用 Overlay 控制器的状态作为重建触发源，避免"首次注册逻辑后不重建"的问题
    final CallUiOverlayController overlay =
        Get.isRegistered<CallUiOverlayController>()
        ? Get.find<CallUiOverlayController>()
        : Get.put<CallUiOverlayController>(
            CallUiOverlayController(),
            permanent: true,
          );
    return Obx(() {
      overlay.state.value; // 订阅状态变化（ringing→connecting→inCall）

      // 机器人通话：使用 HLS 视频播放器
      final session = CallService.to.current;
      if (session?.isRobotCall == true) {
        final streamUrl = session?.robotStreamUrl;
        if (streamUrl != null && streamUrl.isNotEmpty) {
          return SizedBox.expand(
            child: RobotVideoPlayer(streamUrl: streamUrl),
          );
        }
        // 无流地址时显示占位图
        return SizedBox.expand(child: _buildPlaceholder());
      }

      // 普通通话：使用 ZEGO 画布
      if (!Get.isRegistered<CallInCallLogic>()) {
        return const SizedBox.expand(child: ColoredBox(color: Colors.black));
      }
      final logic = Get.find<CallInCallLogic>();
      logic.remoteCanvasTick.value; // 订阅画布变更
      final bool playing = logic.isPlaying.value;
      // 仅当宿主匹配且在播放状态下展示远端画布；否则用头像占位，避免黑屏/双挂载
      if (playing &&
          logic.currentRemoteHost == widget.host &&
          logic.remoteCanvasWidget != null) {
        return SizedBox.expand(child: logic.remoteCanvasWidget!);
      }
      return SizedBox.expand(child: _buildPlaceholder());
    });
  }

  Widget _buildPlaceholder() {
    final service = CallService.to;
    final avatar = (() {
      final p = service.peerUser?.portrait;
      if (p != null && p.trim().isNotEmpty) return p;
      return service.current?.peerAvatar ?? '';
    })();
    Widget placeholder;
    if (avatar.isNotEmpty) {
      placeholder = ClipRRect(
        borderRadius: BorderRadius.circular(
          widget.host == CanvasHost.pip ? 12 : 0,
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage.network(
              url: avatar,
              fit: BoxFit.cover,
              loadStateChanged: (state) {
                if (state.extendedImageLoadState == LoadState.completed) {
                  return ClipRect(
                    child: ImageFiltered(
                      imageFilter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                      child: Transform.scale(
                        scale: 1.08,
                        alignment: Alignment.center,
                        child: state.completedWidget,
                      ),
                    ),
                  );
                }
                return const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF202020), Color(0xFF000000)],
                    ),
                  ),
                );
              },
            ),
            Container(color: const Color(0x33000000)),
          ],
        ),
      );
    } else {
      placeholder = const SizedBox.expand(
        child: ColoredBox(color: Colors.black),
      );
    }
    return IgnorePointer(ignoring: true, child: placeholder);
  }
}
