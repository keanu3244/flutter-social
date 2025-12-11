import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../data/models/gift_models.dart';
import '../../../data/models/im_models.dart' as im;
import '../../../data/models/user_models.dart';
import '../../../i18n/index.dart';
import '../chat_state.dart';
import '../models/chat_message_bundle.dart';

/// 负责管理礼物浮窗队列及其生命周期（出现/消失）。
class ChatGiftFloatController {
  ChatGiftFloatController({
    required ChatState state,
    required int maxBubbleCount,
    required Duration displayDuration,
    required Duration exitDuration,
  }) : _state = state,
       _maxBubbleCount = maxBubbleCount,
       _displayDuration = displayDuration,
       _exitDuration = exitDuration;

  final ChatState _state;
  final int _maxBubbleCount;
  final Duration _displayDuration;
  final Duration _exitDuration;

  final Set<int> _seenMessageIds = <int>{};
  bool _initialized = false;
  final Map<String, Timer> _displayTimers = <String, Timer>{};
  final Map<String, Timer> _exitTimers = <String, Timer>{};

  /// 处理实时消息流，必要时触发礼物浮窗。
  ///
  /// 仅处理对方发送的礼物消息，发送者信息直接从消息中获取。
  void handleIncoming({
    required List<ChatMessageBundle> bundles,
    required Set<String> previousKeys,
    required bool loadingMore,
    required int? selfUid,
  }) {
    if (selfUid == null) return;
    if (!_initialized) {
      _registerSeen(bundles);
      _initialized = true;
      return;
    }
    if (loadingMore) {
      _registerSeen(bundles);
      return;
    }
    for (final ChatMessageBundle bundle in bundles) {
      final im.ContactsMessageData message = bundle.remote;
      if (message.msgType != im.ContactsMessageType.gift) continue;
      final int? msgId = message.msgId;
      if (msgId == null) continue;
      if (_seenMessageIds.contains(msgId)) continue;
      if (previousKeys.contains(bundle.key)) continue;
      // 跳过自己发送的礼物（本地发送时已通过 enqueueLocalGift 处理）
      if (message.senderUid == null || message.senderUid == selfUid) {
        _seenMessageIds.add(msgId);
        continue;
      }
      final im.GiftMessageContentData? gift = message.content?.giftContent;
      if (gift == null) continue;
      // 从消息中获取发送者信息，缺失则跳过
      final String? senderName = message.sendUser?.nick?.trim();
      final String? senderAvatar = message.sendUser?.portrait?.trim();
      if (senderName == null || senderName.isEmpty) {
        _seenMessageIds.add(msgId);
        continue;
      }
      _seenMessageIds.add(msgId);
      final GiftWallItem giftItem = GiftWallItem(
        giftId: gift.giftId,
        giftNameI18n: gift.giftNameI18N,
        resUrl: gift.giftPic,
        iconUrl: gift.giftPic,
        price: gift.giftPrice,
      );
      final int quantity = gift.num ?? 1;
      _enqueueBubble(
        gift: giftItem,
        quantity: quantity,
        senderName: senderName,
        senderAvatar: senderAvatar ?? '',
      );
    }
  }

  /// 本地发送礼物时手动加入浮窗队列。
  void enqueueLocalGift({
    required GiftWallItem gift,
    required int quantity,
    required String senderName,
    required String senderAvatar,
  }) {
    _enqueueBubble(
      gift: gift,
      quantity: quantity,
      senderName: senderName,
      senderAvatar: senderAvatar,
    );
  }

  /// 清理所有定时器，释放资源。
  void dispose({bool clearBubbles = false}) {
    for (final Timer timer in _displayTimers.values) {
      timer.cancel();
    }
    for (final Timer timer in _exitTimers.values) {
      timer.cancel();
    }
    _displayTimers.clear();
    _exitTimers.clear();
    _seenMessageIds.clear();
    if (clearBubbles) {
      _state.giftFloatBubbles.clear();
    }
    _initialized = false;
  }

  void _registerSeen(List<ChatMessageBundle> bundles) {
    for (final ChatMessageBundle bundle in bundles) {
      final int? msgId = bundle.remote.msgId;
      if (msgId != null) {
        _seenMessageIds.add(msgId);
      }
    }
  }

  void _enqueueBubble({
    required GiftWallItem gift,
    required int quantity,
    required String senderName,
    required String senderAvatar,
  }) {
    final String id =
        'gift_float_${DateTime.now().microsecondsSinceEpoch}_${math.Random().nextInt(1000)}';
    final ChatGiftFloatData entry = ChatGiftFloatData(
      id: id,
      userName: senderName,
      userAvatar: senderAvatar,
      giftName: _resolveGiftName(gift),
      giftImageUrl: _resolveGiftImageUrl(gift) ?? '',
      quantity: quantity,
      visible: false,
    );

    final List<ChatGiftFloatData> list = _state.giftFloatBubbles;
    while (list.length >= _maxBubbleCount) {
      final ChatGiftFloatData oldest = list.first;
      final bool wasVisible = oldest.visible;
      _removeBubble(oldest.id);
      if (wasVisible) {
        break;
      }
    }
    list.add(entry);
    _scheduleEntrance(id);

    _displayTimers[id]?.cancel();
    _displayTimers[id] = Timer(_displayDuration, () {
      _removeBubble(id, cancelTimer: false);
    });
  }

  void _removeBubble(String id, {bool cancelTimer = true}) {
    final Timer? displayTimer = _displayTimers.remove(id);
    if (cancelTimer) {
      displayTimer?.cancel();
    }
    final int index = _state.giftFloatBubbles.indexWhere(
      (ChatGiftFloatData item) => item.id == id,
    );
    if (index < 0) return;
    final ChatGiftFloatData data = _state.giftFloatBubbles[index];
    if (!data.visible) {
      _state.giftFloatBubbles.removeAt(index);
      return;
    }
    _state.giftFloatBubbles[index] = data.copyWith(visible: false);
    _exitTimers[id]?.cancel();
    _exitTimers[id] = Timer(_exitDuration, () {
      _exitTimers.remove(id);
      _state.giftFloatBubbles.removeWhere(
        (ChatGiftFloatData item) => item.id == id,
      );
    });
  }

  void _scheduleEntrance(String id) {
    WidgetsBinding.instance.addPostFrameCallback((Duration _) {
      _setVisibility(id, true);
    });
  }

  void _setVisibility(String id, bool visible) {
    final int index = _state.giftFloatBubbles.indexWhere(
      (ChatGiftFloatData item) => item.id == id,
    );
    if (index < 0) return;
    final ChatGiftFloatData current = _state.giftFloatBubbles[index];
    if (current.visible == visible) return;
    _state.giftFloatBubbles[index] = current.copyWith(visible: visible);
  }

  String _resolveGiftName(GiftWallItem gift) {
    final String resolved = gift.giftNameI18n?.showLang ?? '';
    if (resolved.isNotEmpty) {
      return resolved;
    }
    final int? giftId = gift.giftId;
    if (giftId != null) {
      return '$giftId';
    }
    return TranslationKeys.msgTypeGift.tr;
  }

  String? _resolveGiftImageUrl(GiftWallItem gift) {
    final String? resUrl = gift.resUrl?.trim();
    if (resUrl != null && resUrl.isNotEmpty) {
      return resUrl;
    }
    final String? iconUrl = gift.iconUrl?.trim();
    if (iconUrl != null && iconUrl.isNotEmpty) {
      return iconUrl;
    }
    return null;
  }
}
