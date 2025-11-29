import 'dart:async';

import 'package:get/get.dart';

import '../data/models/im_models.dart' as im;
import '../services/event_bus_service.dart';
import '../services/events/gift_notify_event.dart';
import '../services/navigation/chat_navigator.dart';
import '../widgets/gift_notify_banner.dart';

/// 礼物通知服务
///
/// 监听礼物事件并显示全局通知横幅，点击横幅可跳转到聊天页面。
class GiftNotifyService extends GetxService {
  GiftNotifyService({ChatNavigator? chatNavigator})
      : _chatNavigator = chatNavigator;

  static GiftNotifyService get to => Get.find<GiftNotifyService>();

  final EventBusService _eventBus = EventBusService.to;
  final ChatNavigator? _chatNavigator;

  /// 获取 ChatNavigator，懒加载以避免初始化顺序问题
  ChatNavigator get _navigator =>
      _chatNavigator ?? Get.find<ChatNavigator>();

  StreamSubscription<GiftNotifyEvent>? _subscription;
  final Map<String, Timer> _autoDismissTimers = <String, Timer>{};

  @override
  void onInit() {
    super.onInit();
    _subscription = _eventBus.on<GiftNotifyEvent>().listen(_handleGiftEvent);
  }

  void _handleGiftEvent(GiftNotifyEvent event) {
    if (event.senderUid <= 0) return;
    if (_navigator.isChatOpen(event.senderUid)) {
      return;
    }

    final String tag = event.msgId != null
        ? 'gift-notify-${event.msgId}'
        : 'gift-notify-${event.senderUid}-${event.timestamp.microsecondsSinceEpoch}';

    _dismiss(tag);
    GiftNotifyBanner.show(
      tag: tag,
      event: event,
      onTap: () {
        _openChat(event);
        _dismiss(tag);
      },
      onClose: () => _dismiss(tag),
    );
    _autoDismissTimers[tag]?.cancel();
    _autoDismissTimers[tag] = Timer(
      const Duration(seconds: 5),
      () => _dismiss(tag),
    );
  }

  void _dismiss(String tag) {
    final Timer? timer = _autoDismissTimers.remove(tag);
    timer?.cancel();
    GiftNotifyBanner.dismiss(tag);
  }

  void _openChat(GiftNotifyEvent event) {
    final int sender = event.senderUid;
    if (sender <= 0) return;
    _navigator.openChat(
      contactId: event.contactId,
      peerUid: sender,
      peerName: event.senderName,
      peerAvatar: event.senderAvatar ?? '',
      from: im.IMSendMessageFrom.topFloatingWindow,
    );
  }

  @override
  void onClose() {
    _subscription?.cancel();
    for (final Timer timer in _autoDismissTimers.values) {
      timer.cancel();
    }
    _autoDismissTimers.clear();
    super.onClose();
  }
}
