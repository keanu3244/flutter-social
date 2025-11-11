import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zego_express_engine/zego_express_engine.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../features/call/service/call_service.dart';
import '../../features/call/domain/call_state.dart';
// import '../../features/pip/pip_service.dart';
import '../../features/pip/call_overlay_controller.dart';
import 'runtime/pip_controller.dart';
import '../../constants/app_colors.dart';
import '../../data/models/user_models.dart';
import '../../gen/assets.gen.dart';
import '../../pages/call/call_incall_logic.dart';
import '../../pages/call/call_ringing_logic.dart';
import '../../pages/call/call_ringing_view.dart';
import '../../pages/call/call_incall_view.dart';
// import 'incall_full_surface.dart';
import '../../pages/call/widgets/remote_canvas_view.dart';
import 'package:extended_image/extended_image.dart';
import 'dart:ui';
// 自研应用内 PiP 视图
// 单容器通话表层
import 'call_surface.dart';

/// 对外提供将通话浮层置顶的入口（供 NavigatorObserver 调用）。
class GlobalPipHostPortal {
  static void Function()? bringToTop;
}
// import '../../routes/app_routes.dart';

/// 全局 PIP 宿主：将通话表层以 OverlayEntry 的形式插入到 Navigator 的 Overlay。
/// 这样路由跳转不会影响小窗/全屏的存在；而对话框/系统弹窗（PopupRoute）仍可叠在其上方。
class GlobalPipHost extends StatefulWidget {
  const GlobalPipHost({super.key, required this.child});
  final Widget child;

  @override
  State<GlobalPipHost> createState() => _GlobalPipHostState();
}

class _GlobalPipHostState extends State<GlobalPipHost> {
  OverlayEntry? _entry;
  OverlayState? _overlay;

  @override
  void didChangeDependencies() {
    // 方案B：不再插入到根 Overlay，改回全局 Stack 盖层
    super.didChangeDependencies();
  }

  void _ensureInserted() {
    final overlayState = Get.key.currentState?.overlay;
    if (overlayState == null) return;
    if (_entry != null && _overlay == overlayState) return;
    _overlay = overlayState;
    _entry?.remove();
    _entry = OverlayEntry(
      maintainState: true,
      builder: (_) => const CallSurface(),
    );
    _overlay!.insert(_entry!);
    // 插入后暴露置顶能力
    GlobalPipHostPortal.bringToTop = bringToTop;
  }

  /// 提供给外部（NavigatorObserver）在 PageRoute 切换后将浮层置顶
  void bringToTop() {
    if (_overlay == null || _entry == null) return;
    try {
      final e = _entry!;
      e.remove();
      _overlay!.insert(e);
    } catch (_) {}
  }

  @override
  void dispose() {
    try { _entry?.remove(); } catch (_) {}
    _entry = null;
    _overlay = null;
    GlobalPipHostPortal.bringToTop = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 方案B：全局 Stack（Navigator 下方是页面，上方是通话层）
    return Stack(
      children: [
        widget.child,
        const CallSurface(),
      ],
    );
  }
}

// 旧的全屏浮层已被 CallSurface 取代，保留空壳以便回退

/// 小窗内容：
/// - 呼叫中：头像/昵称 + 接听/挂断
/// - 通话中：远端视频 + 右下角时长
class _PipMini extends StatefulWidget {
  const _PipMini();
  @override
  State<_PipMini> createState() => _PipMiniState();
}

class _PipMiniState extends State<_PipMini> with TickerProviderStateMixin {
  final GlobalKey _pipKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final CallService call = CallService.to;
    final ses = call.current;
    // 修复：小窗内容对通话状态响应式刷新（来电→接听→连接中/通话）
    return StreamBuilder<CallState>(
      stream: call.watchState(),
      initialData: call.state,
      builder: (context, snapshot) {
        final state = snapshot.data ?? call.state;
        final expanding = Get.isRegistered<InAppPipController>()
            ? InAppPipController.to.expandToFull.value
            : false;
        if (expanding) {
          // 为了获得与 pip_view 一致的“同体放大”效果：
          // 动画期间将小窗内容切换为与全屏一致的内容（根据状态选择），
          // 随着 InAppPipView 的 AnimatedPositioned/AnimatedContainer 放大至全屏，
          // 动画完成后真正切换到全屏浮层，视觉无闪烁。
          if (state == CallState.inCall || state == CallState.connecting) {
            return ClipRRect(
              key: _pipKey,
              borderRadius: BorderRadius.circular(12.r),
              child: const CallInCallContent(),
            );
          } else {
            return ClipRRect(
              key: _pipKey,
              borderRadius: BorderRadius.circular(12.r),
              child: const CallRingingView(),
            );
          }
        }
        if (state == CallState.ringingIncoming || state == CallState.ringingOutgoing) {
      final String avatar = (ses != null && ses.peerAvatar.isNotEmpty)
          ? ses.peerAvatar
          : (call.peerUser?.portrait ?? '');
      final String sessionNick = ses?.peerNickname ?? '';
      final bool isIncoming = state == CallState.ringingIncoming;
      // 自研 InAppPipView 不再对 top 内容做缩放，
      // 直接按 .w/.sp 尺寸渲染，因此不需要历史的“逆向补偿”。
      const double inv = 1.0;

      return ClipRRect(
        borderRadius: BorderRadius.circular(12.r),
        child: Stack(key: _pipKey,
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
                // 根据当前通话状态，预先指定回全屏应呈现的目标态，避免回到呼叫页
                try {
                  final s = CallService.to.state;
                  if (s == CallState.inCall) {
                    CallUiOverlayController.to.setFullStateHint(CallUiOverlayState.inCallFull);
                  } else if (s == CallState.connecting) {
                    CallUiOverlayController.to.setFullStateHint(CallUiOverlayState.connecting);
                  } else {
                    CallUiOverlayController.to.setFullStateHint(CallUiOverlayState.ringingFull);
                  }
                } catch (_) {}
                try { InAppPipController.to.beginExpandToFull(); } catch (_) {}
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
                                // 先本地 UI 乐观切到“连接中”，并创建通话逻辑
                                try { CallService.to.beginConnectingUiOptimistic(); } catch (_) {}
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
        // 连接中/通话中：远端画面 + 时长（连接中时计时为 00:00）
        return ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Stack(key: _pipKey,
            children: [
              const RemoteCanvasView(host: CanvasHost.pip),
              // 通话中：点击小窗空白区域回全屏
              Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () {
                try {
                  final s = CallService.to.state;
                  if (s == CallState.inCall) {
                    CallUiOverlayController.to.setFullStateHint(CallUiOverlayState.inCallFull);
                  } else if (s == CallState.connecting) {
                    CallUiOverlayController.to.setFullStateHint(CallUiOverlayState.connecting);
                  } else {
                    CallUiOverlayController.to.setFullStateHint(CallUiOverlayState.ringingFull);
                  }
                } catch (_) {}
                try { InAppPipController.to.beginExpandToFull(); } catch (_) {}
              },
            ),
          ),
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
      },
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
