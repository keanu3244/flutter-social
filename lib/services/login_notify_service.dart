import 'dart:async';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../core/logger/app_logger.dart';
import '../data/models/im_models.dart' as im;
import '../data/models/user_models.dart' show AppI18nShowLangExtension;
import '../i18n/index.dart';
import '../routes/app_routes.dart';
import 'event_bus_service.dart';
import 'events/im_events.dart';
import 'long_link_service.dart';
import 'user_service.dart';

/// 登录/登出类长连事件处理服务
/// - 监听 ImLoginMessageEvent
/// - 三种 tp 均执行登出流程：login / black_logout / unregister_logout
class LoginNotifyService extends GetxService {
  LoginNotifyService();

  static LoginNotifyService get to => Get.find<LoginNotifyService>();

  final EventBusService _eventBus = EventBusService.to;
  StreamSubscription<ImLoginMessageEvent>? _subscription;

  // 防抖，避免重复处理多条相同的强制登出消息
  bool _processing = false;

  @override
  void onInit() {
    super.onInit();
    _subscription = _eventBus.on<ImLoginMessageEvent>().listen(_handleLogin);
  }

  Future<void> _handleLogin(ImLoginMessageEvent event) async {
    if (event.messages.isEmpty) return;

    // 三种 tp 均登出：login / black_logout / unregister_logout
    final List<im.SocketLoginLinkMsg> linkMsgs = event.linkMsgs;
    im.SocketLoginLinkMsg? toHandle;
    for (final im.SocketLoginLinkMsg m in linkMsgs) {
      if (m.tp == im.LoginLinkMsgType.login ||
          m.tp == im.LoginLinkMsgType.blackLogout ||
          m.tp == im.LoginLinkMsgType.unregisterLogout) {
        toHandle = m;
        break;
      }
    }

    if (toHandle != null) {
      if (_processing) return;
      _processing = true;
      try {
        final String? tips = toHandle.langTips?.showLang;
        if (tips != null && tips.isNotEmpty) {
          SmartDialog.showToast(tips);
        } else {
          SmartDialog.showToast(TranslationKeys.unauthorized.tr);
        }

        // 依次停止长连、清理本地态并回到登录页
        try {
          await LongLinkService.to.logout();
        } catch (e, s) {
          appLogger.logger.e(
            '停止长连失败',
            error: e,
            stackTrace: s,
          );
        }
        try {
          await UserService.to.clearAuth();
        } catch (e, s) {
          appLogger.logger.e(
            '清理登录态失败',
            error: e,
            stackTrace: s,
          );
        }
        AppRoute.login.offAllNamed();
      } finally {
        // 下一帧允许再次处理
        Future.microtask(() => _processing = false);
      }
      return;
    }
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
