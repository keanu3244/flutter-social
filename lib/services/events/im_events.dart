import '../../data/models/im_models.dart' as im;

/// 长链下发的即时消息事件。
class ImPeerMessageEvent {
  const ImPeerMessageEvent({required this.socketMessages});

  final List<im.SocketImPeerMessageData> socketMessages;

  /// 便捷获取消息正文（过滤掉空值）。
  List<im.ContactsMessageData> get messages => socketMessages.map((im.SocketImPeerMessageData e) => e.linkMsg?.info).whereType<im.ContactsMessageData>().toList(growable: false);
}

/// 长链下发的多媒体消息事件。
class ImMediaMessageEvent {
  const ImMediaMessageEvent({required this.messages});

  final List<im.SocketMediaMessageData> messages;
}

/// 长链下发的登录/登出类事件（ev = login）。
class ImLoginMessageEvent {
  const ImLoginMessageEvent({required this.messages});

  final List<im.SocketLoginMessageData> messages;

  /// 便捷获取 link_msg 列表
  List<im.SocketLoginLinkMsg> get linkMsgs => messages.map((e) => e.linkMsg).whereType<im.SocketLoginLinkMsg>().toList(growable: false);
}

/// 长链下发的全局客户端事件（ev = global.client）。
/// 用于处理金币更新、配置变更等全局通知。
class ImGlobalClientMessageEvent {
  const ImGlobalClientMessageEvent({required this.messages});

  final List<im.SocketGlobalClientMessageData> messages;

  /// 便捷获取 link_msg 列表
  List<im.SocketGlobalClientLinkMsg> get linkMsgs => messages.map((e) => e.linkMsg).whereType<im.SocketGlobalClientLinkMsg>().toList(growable: false);
}

/// 长链下发的心愿单礼物事件（ev = wishlist_gift）。
class ImWishlistGiftMessageEvent {
  const ImWishlistGiftMessageEvent({required this.messages});

  final List<im.SocketWishlistGiftMessageData> messages;

  /// 便捷获取 link_msg 列表
  List<im.SocketWishlistGiftLinkMsg> get linkMsgs => messages.map((e) => e.linkMsg).whereType<im.SocketWishlistGiftLinkMsg>().toList(growable: false);

  /// 便捷获取礼物信息列表
  List<im.SocketWishlistGiftInfo> get giftInfos => linkMsgs.map((e) => e.giftInfo).whereType<im.SocketWishlistGiftInfo>().toList(growable: false);
}
