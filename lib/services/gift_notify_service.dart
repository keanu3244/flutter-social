import 'dart:async';

import 'package:get/get.dart';

import '../data/models/im_models.dart' as im;
import '../pages/chat/chat_arguments.dart';
import '../routes/app_routes.dart';
import '../services/event_bus_service.dart';
import '../services/events/gift_notify_event.dart';
import '../widgets/gift_notify_banner.dart';

class GiftNotifyService extends GetxService {
  GiftNotifyService();

  static GiftNotifyService get to => Get.find<GiftNotifyService>();

  final EventBusService _eventBus = EventBusService.to;
  final RxBool _chatActive = false.obs;
  final RxInt _chatPeerUid = 0.obs;

  StreamSubscription<GiftNotifyEvent>? _subscription;
  final Map<String, Timer> _autoDismissTimers = <String, Timer>{};

  @override
  void onInit() {
    super.onInit();
    _subscription = _eventBus.on<GiftNotifyEvent>().listen(_handleGiftEvent);
  }

  void _handleGiftEvent(GiftNotifyEvent event) {
    if (event.senderUid <= 0) return;
    if (_chatActive.value && _chatPeerUid.value == event.senderUid) {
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
    final ChatArguments args = ChatArguments(
      contactId: event.contactId,
      peerUid: sender,
      peerName: event.senderName,
      peerAvatar: event.senderAvatar ?? '',
      from: im.IMSendMessageFrom.topFloatingWindow,
    );
    AppRoute.chat.toNamed(arguments: args, preventDuplicates: false);
  }

  void markChatActive({required int peerUid}) {
    _chatActive.value = true;
    _chatPeerUid.value = peerUid;
  }

  void markChatInactive() {
    _chatActive.value = false;
    _chatPeerUid.value = 0;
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
