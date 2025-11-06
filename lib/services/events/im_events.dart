import '../../data/models/im_models.dart' as im;

/// 长链下发的即时消息事件。
class ImPeerMessageEvent {
  const ImPeerMessageEvent({required this.socketMessages});

  final List<im.SocketImPeerMessageData> socketMessages;

  /// 便捷获取消息正文（过滤掉空值）。
  List<im.ContactsMessageData> get messages => socketMessages
      .map((im.SocketImPeerMessageData e) => e.linkMsg?.info)
      .whereType<im.ContactsMessageData>()
      .toList(growable: false);
}

/// 长链下发的多媒体消息事件。
class ImMediaMessageEvent {
  const ImMediaMessageEvent({required this.messages});

  final List<im.SocketMediaMessageData> messages;
}
