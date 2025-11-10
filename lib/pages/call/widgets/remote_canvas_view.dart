import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../call_incall_logic.dart';
import 'package:extended_image/extended_image.dart';
import 'dart:ui';
import '../../../features/call/service/call_service.dart';

/// 用于在不同宿主（全屏/小窗）之间迁移 ZEGO 远端画布，确保同一时刻只有一个画布实例。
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
    final logic = Get.find<CallInCallLogic>();
    await logic.attachRemoteTo(widget.host);
  }

  @override
  Widget build(BuildContext context) {
    final logic = Get.find<CallInCallLogic>();
    return Obx(() {
      logic.remoteCanvasTick.value; // 触发重建
      if (logic.currentRemoteHost == widget.host && logic.remoteCanvasWidget != null) {
        return logic.remoteCanvasWidget!;
      }
      // 占位：使用对方头像做模糊背景；不叠加前景头像，不影响其他 UI/预览层显示
      final avatar = CallService.to.current?.peerAvatar ?? '';
      Widget placeholder;
      if (avatar.isNotEmpty) {
        placeholder = ClipRRect(
          borderRadius: BorderRadius.circular(widget.host == CanvasHost.pip ? 12 : 0),
          child: Stack(
            fit: StackFit.expand,
            children: [
              ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: ExtendedImage.network(
                  avatar,
                  cache: true,
                  fit: BoxFit.cover,
                ),
              ),
              Container(color: const Color(0x33000000)),
            ],
          ),
        );
      } else {
        placeholder = const SizedBox.expand(child: ColoredBox(color: Colors.black));
      }
      // 不拦截手势，确保底层 UI 与预览不受影响
      return IgnorePointer(ignoring: true, child: placeholder);
    });
  }
}
