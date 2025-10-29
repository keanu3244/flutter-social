import '../../data/models/im_models.dart' as im;

/// 聊天页面导航参数，确保入参结构明确可控。
class ChatArguments {
  const ChatArguments({
    this.contactId,
    required this.peerUid,
    required this.peerName,
    required this.peerAvatar,
    required this.from,
    this.isOfficial,
  });

  /// 会话 ID，可能为空（新会话）。
  final num? contactId;

  /// 聊天对端的用户 ID。
  final num peerUid;

  /// 聊天对端展示昵称。
  final String peerName;

  /// 聊天对端头像地址。
  final String peerAvatar;

  /// 消息来源标记，用于服务端统计。
  final im.IMSendMessageFrom from;

  /// 是否为官方账号
  final bool? isOfficial;

  /// 从会话数据转换为导航参数，便于消息列表直接跳转。
  factory ChatArguments.fromConversation(im.ContactsData data) {
    final peer = data.peerUser;
    final String rawNick = peer?.nick?.toString() ?? '';
    final String displayNick = rawNick.trim();
    return ChatArguments(
      contactId: data.contactId,
      peerUid: peer?.uid ?? 0,
      peerName: displayNick.isNotEmpty ? displayNick : '${peer?.uid ?? ''}',
      peerAvatar: peer?.portrait ?? '',
      from: im.IMSendMessageFrom.imChatList,
      isOfficial: data.isOfficial,
    );
  }

  Map<String, dynamic> toMap() => <String, dynamic>{
    'contactId': contactId,
    'peerUid': peerUid,
    'peerName': peerName,
    'peerAvatar': peerAvatar,
    'from': from.value,
    'isOfficial': isOfficial,
  };
}
