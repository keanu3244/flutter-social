import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zego_express_engine/zego_express_engine.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../features/call/service/call_service.dart';
import '../../features/call/domain/call_state.dart';
import '../../features/pip/pip_service.dart';
import '../../features/pip/call_overlay_controller.dart';
import '../../constants/app_colors.dart';
import '../../data/models/user_models.dart';
import '../../gen/assets.gen.dart';
import '../../pages/call/call_incall_logic.dart';
import '../../pages/call/call_ringing_logic.dart';
import '../../pages/call/call_ringing_view.dart';
import '../../pages/call/call_incall_view.dart';
import '../../pages/call/widgets/remote_canvas_view.dart';
import 'package:extended_image/extended_image.dart';
import 'dart:ui';
import 'package:pip_view/pip_view.dart';
// import '../../routes/app_routes.dart';

/// 全局 PIP 宿主：包裹整个 App 的 Navigator，确保页面跳转不影响小窗显示。
class GlobalPipHost extends StatelessWidget {
  const GlobalPipHost({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final CallPipService svc = CallPipService.to;
    return Obx(() {
      final bool floating = svc.isActive.value;
      final overlayState = CallUiOverlayController.to.state.value;
      final showFullOverlay = overlayState == CallUiOverlayState.ringingFull ||
          overlayState == CallUiOverlayState.inCallFull ||
          overlayState == CallUiOverlayState.connecting;
      return Stack(
        children: [
          RawPIPView(
            initialCorner: PIPViewCorner.topRight,
            floatingWidth: 124.w,
            floatingHeight: 220.w,
            avoidKeyboard: true,
            topWidget: floating ? const _PipMini() : null,
            bottomWidget: child,
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 240),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              final fade = FadeTransition(opacity: animation, child: child);
              return ScaleTransition(
                scale: Tween<double>(begin: 0.96, end: 1.0).animate(animation),
                child: fade,
              );
            },
            child: showFullOverlay
                ? PopScope(
                    key: ValueKey(overlayState),
                    canPop: false,
                    onPopInvokedWithResult: (didPop, result) {
                      // Android 物理返回：先退到小窗，不关闭通话
                      svc.present();
                      CallUiOverlayController.to.toPipMini();
                    },
                    child: _FullScreenCallOverlay(state: overlayState),
                  )
                : const SizedBox.shrink(key: ValueKey('hidden')),
          ),
        ],
      );
    });
  }
}

class _FullScreenCallOverlay extends StatelessWidget {
  const _FullScreenCallOverlay({required this.state});
  final CallUiOverlayState state;

  @override
  Widget build(BuildContext context) {
    Widget content;
    // 确保对应逻辑已注册（避免通过路由 Binding 注入的依赖缺失）
    switch (state) {
      case CallUiOverlayState.ringingFull:
        if (!Get.isRegistered<CallRingingLogic>()) {
          Get.put<CallRingingLogic>(CallRingingLogic());
        }
        break;
      case CallUiOverlayState.inCallFull:
      case CallUiOverlayState.connecting:
        if (!Get.isRegistered<CallInCallLogic>()) {
          Get.put<CallInCallLogic>(CallInCallLogic());
        }
        break;
      default:
        break;
    }
    switch (state) {
      case CallUiOverlayState.ringingFull:
        content = const CallRingingView();
        break;
      case CallUiOverlayState.inCallFull:
      case CallUiOverlayState.connecting:
        content = const CallInCallContent();
        break;
      default:
        content = const SizedBox.shrink();
    }
    return Positioned.fill(child: content);
  }
}

/// 小窗内容：
/// - 呼叫中：头像/昵称 + 接听/挂断
/// - 通话中：远端视频 + 右下角时长
class _PipMini extends StatelessWidget {
  const _PipMini();
  @override
  Widget build(BuildContext context) {
    final CallService call = CallService.to;
    final state = call.state;
    final ses = call.current;
    if (state == CallState.ringingIncoming || state == CallState.ringingOutgoing) {
      final String avatar = (ses != null && ses.peerAvatar.isNotEmpty)
          ? ses.peerAvatar
          : (call.peerUser?.portrait ?? '');
      final String sessionNick = ses?.peerNickname ?? '';
      final bool isIncoming = state == CallState.ringingIncoming;
      final Size screen = MediaQuery.of(context).size;
      final double floatingW = 124.w;
      // 仅按宽度比计算补偿，确保 .w 尺寸与设计一致，避免过补偿
      final double scale = floatingW / screen.width;
      final double inv = scale == 0 ? 1.0 : (1.0 / scale);

      return ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 背景：头像高斯模糊 + 轻遮罩（缓存）
            if (avatar.isNotEmpty)
              ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: ExtendedImage.network(
                  avatar,
                  cache: true,
                  fit: BoxFit.cover,
                ),
              )
            else
              const ColoredBox(color: Colors.black),
            Container(color: const Color(0x33000000)),

            // 背景点击：除按钮区域外点击整体进入全屏（放在内容之下，避免遮挡按钮点击）
            GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                CallPipService.to.dismiss();
                CallUiOverlayController.to.backFromPip();
              },
              child: const SizedBox.expand(),
            ),

            // 内容（整体居中）：上-头像（12.w 间距），中-昵称（单行省略 3.w 间距）+ 性别年龄，
            //      下-按钮（与中部间距 20.w）
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 顶部头像
                  CircleAvatar(
                    radius: 36.w * inv,
                    backgroundColor: Colors.white24,
                    backgroundImage: avatar.isNotEmpty
                        ? ExtendedNetworkImageProvider(avatar, cache: true)
                        : null,
                  ),
                  SizedBox(height: 12.w * inv),
                  // 中部：昵称（12.sp） + 性别年龄（10.sp）。呼出仅显示“拨打中...”
                  Center(
                    child: isIncoming
                        ? StreamBuilder(
                            stream: CallService.to.watchPeerUser(),
                            builder: (context, snapshot) {
                              final u = snapshot.data ?? CallService.to.peerUser;
                              final g = u?.gender; // 1:女 2:男
                              final int age = (u?.age ?? 0).toInt();
                              // 优先展示接口返回的昵称；若 session 内是纯数字（uid），则隐藏避免误显示 uid
                              String nick = '';
                              if (u != null && u.nick.trim().isNotEmpty) {
                                nick = u.nick.trim();
                              } else if (sessionNick.trim().isNotEmpty &&
                                  !RegExp(r'^\d+$').hasMatch(sessionNick.trim())) {
                                nick = sessionNick.trim();
                              }
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // 昵称 12.sp
                                  Text(
                                    nick,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(color: Colors.white, fontSize: 12.sp * inv),
                                  ),
                                  SizedBox(height: 3.w * inv),
                                  // 性别 + 年龄 10.sp
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (g != null) ...[
                                        (g == Gender.female
                                                ? Assets.images.femaleIco
                                                : Assets.images.maleIco)
                                            .image(width: 12.w * inv, height: 12.w * inv, fit: BoxFit.contain),
                                        SizedBox(width: 4.w * inv),
                                      ],
                                      if (age > 0)
                                        Text('$age', style: TextStyle(color: Colors.white70, fontSize: 10.sp * inv))
                                      else
                                        const SizedBox.shrink(),
                                    ],
                                  ),
                                ],
                              );
                            },
                          )
                        : Builder(builder: (context) {
                            final u = CallService.to.peerUser;
                            // 主叫小窗也优先用接口昵称；否则使用 session 昵称（若为纯 uid 则隐藏）
                            String nick = '';
                            if (u != null && u.nick.trim().isNotEmpty) {
                              nick = u.nick.trim();
                            } else if (sessionNick.trim().isNotEmpty &&
                                !RegExp(r'^\d+$').hasMatch(sessionNick.trim())) {
                              nick = sessionNick.trim();
                            }
                            return Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                nick,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: Colors.white, fontSize: 12.sp * inv),
                              ),
                              SizedBox(height: 3.w * inv),
                              Text(
                                '拨打中，请稍等...',
                                style: TextStyle(color: Colors.white70, fontSize: 11.sp * inv),
                              ),
                            ],
                          );
                        }),
                  ),
                  SizedBox(height: 20.w * inv),
                  // 底部：来电显示“挂断/接听”，呼出不显示
                  isIncoming
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // 挂断 40.w 圆形
                            _miniHangup(
                              size: 40.w * inv,
                              iconSize: 18.sp * inv,
                              onTap: () async {
                                if (Get.isRegistered<CallRingingLogic>()) {
                                  await Get.find<CallRingingLogic>().onRejectOrHangup();
                                } else {
                                  await CallService.to.answerIncoming(accepted: false);
                                }
                              },
                            ),
                            // 接听 52x40 矩形圆角
                            _miniAccept(
                              width: 52.w * inv,
                              height: 40.w * inv,
                              iconSize: 18.sp * inv,
                              onTap: () async {
                                if (Get.isRegistered<CallRingingLogic>()) {
                                  await Get.find<CallRingingLogic>().onAccept();
                                } else {
                                  await CallService.to.answerIncoming(accepted: true);
                                }
                              },
                            ),
                          ],
                        )
                      : const SizedBox(height: 28),
                ],
              ),
            ),
          ],
        ),
      );
    }
    // 通话中：远端画面 + 时长
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Stack(
        children: [
          const RemoteCanvasView(host: CanvasHost.pip),
          Positioned(
            bottom: 4.h,
            right: 6.w,
            child: Obx(() {
              final seconds = Get.isRegistered<CallInCallLogic>()
                  ? Get.find<CallInCallLogic>().callSeconds.value
                  : 0;
              final mm = (seconds ~/ 60).toString().padLeft(2, '0');
              final ss = (seconds % 60).toString().padLeft(2, '0');
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text('$mm:$ss', style: TextStyle(color: Colors.white, fontSize: 10.sp)),
              );
            }),
          )
        ],
      ),
    );
  }
}

Widget _miniHangup({required double size, required double iconSize, required VoidCallback onTap}) {
  return SizedBox(
    width: size,
    height: size,
    child: Material(
      color: AppColor.dangerColorDanger.color,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Center(
          child: Icon(Icons.call_end, color: Colors.white, size: iconSize),
        ),
      ),
    ),
  );
}

Widget _miniAccept({required double width, required double height, required double iconSize, required VoidCallback onTap}) {
  return SizedBox(
    width: width,
    height: height,
    child: Material(
      color: Colors.greenAccent.shade400,
      borderRadius: BorderRadius.circular(20.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(20.r),
        onTap: onTap,
        child: Center(child: Icon(Icons.call, color: Colors.white, size: iconSize)),
      ),
    ),
  );
}

class _PipRemotePlayer extends StatefulWidget {
  const _PipRemotePlayer();
  @override
  State<_PipRemotePlayer> createState() => _PipRemotePlayerState();
}

class _PipRemotePlayerState extends State<_PipRemotePlayer> {
  Widget? _player;
  int? _viewId;
  StreamSubscription<CallState>? _sub;

  @override
  void initState() {
    super.initState();
    _attach();
    _sub = CallService.to.watchState().listen((s) {
      if (s == CallState.connecting || s == CallState.inCall) {
        _detach().then((_) => _attach());
      } else if (s == CallState.ended || s == CallState.idle) {
        _detach();
      }
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    _detach();
    super.dispose();
  }

  Future<void> _attach() async {
    try {
      final logic = Get.isRegistered<CallInCallLogic>() ? Get.find<CallInCallLogic>() : null;
      final streamID = logic?.service.current?.remoteStreamId;
      if (streamID == null || streamID.isEmpty) return;
      _player = await ZegoExpressEngine.instance.createCanvasView((int viewID) async {
        _viewId = viewID;
        final canvas = ZegoCanvas.view(_viewId!);
        await ZegoExpressEngine.instance.startPlayingStream(streamID, canvas: canvas);
        if (mounted) setState(() {});
      });
      if (mounted) setState(() {});
    } catch (_) {}
  }

  Future<void> _detach() async {
    try {
      if (_viewId != null) {
        final logic = Get.isRegistered<CallInCallLogic>() ? Get.find<CallInCallLogic>() : null;
        final streamID = logic?.service.current?.remoteStreamId;
        if (streamID != null && streamID.isNotEmpty) {
          await ZegoExpressEngine.instance.stopPlayingStream(streamID);
        }
        await ZegoExpressEngine.instance.destroyCanvasView(_viewId!);
        _viewId = null;
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return _player ?? Container(color: Colors.black);
  }
}
