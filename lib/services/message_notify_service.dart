import 'dart:async';

import 'package:get/get.dart';

import '../data/models/im_models.dart' as im;
import '../pages/chat/chat_arguments.dart';
import '../pages/chat/chat_logic.dart';
import '../routes/app_routes.dart';
import 'event_bus_service.dart';
import 'events/message_notify_event.dart';
import '../widgets/message_notify_banner.dart';

class MessageNotifyService extends GetxService {
  MessageNotifyService();

  static MessageNotifyService get to => Get.find<MessageNotifyService>();

  final EventBusService _eventBus = EventBusService.to;
  StreamSubscription<MessageNotifyEvent>? _subscription;
  final Map<String, Timer> _autoDismissTimers = <String, Timer>{};

  @override
  void onInit() {
    super.onInit();
    _subscription = _eventBus.on<MessageNotifyEvent>().listen(
      _handleMessageEvent,
    );
  }

  void _handleMessageEvent(MessageNotifyEvent event) {
    if (event.senderUid <= 0) return;
    if (_isChatOpen(event.senderUid)) return;

    final String tag = event.msgId != null
        ? 'msg-notify-${event.msgId}'
        : 'msg-notify-${event.senderUid}-${event.timestamp.microsecondsSinceEpoch}';

    _dismiss(tag);
    MessageNotifyBanner.show(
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

  bool _isChatOpen(int peerUid) {
    final String tag = ChatLogic.buildPeerTag(peerUid);
    return Get.isRegistered<ChatLogic>(tag: tag);
  }

  void _openChat(MessageNotifyEvent event) {
    final ChatArguments args = ChatArguments(
      contactId: event.contactId,
      peerUid: event.senderUid,
      peerName: event.senderName,
      peerAvatar: event.senderAvatar ?? '',
      from: im.IMSendMessageFrom.topFloatingWindow,
    );
    AppRoute.chat.toNamed(arguments: args, preventDuplicates: false);
  }

  void _dismiss(String tag) {
    final Timer? timer = _autoDismissTimers.remove(tag);
    timer?.cancel();
    MessageNotifyBanner.dismiss(tag);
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
