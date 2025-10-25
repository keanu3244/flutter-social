import '../../data/models/im_models.dart' as im;

/// 聊天页面导航参数，确保入参结构明确可控。
class ChatArguments {
  const ChatArguments({
    required this.contactId,
    required this.peerUid,
    required this.peerName,
    required this.peerAvatar,
  });

  /// 会话 ID，作为 Logic tag 与服务端请求的核心参数。
  final int contactId;

  /// 聊天对端的用户 ID。
  final int peerUid;

  /// 聊天对端展示昵称。
  final String peerName;

  /// 聊天对端头像地址。
  final String peerAvatar;

  /// 从会话数据转换为导航参数，便于消息列表直接跳转。
  factory ChatArguments.fromConversation(im.ContactsData data) {
    final peer = data.peerUser;
    final String rawNick = peer?.nick?.toString() ?? '';
    final String displayNick = rawNick.trim();
    return ChatArguments(
      contactId: data.contactId ?? 0,
      peerUid: peer?.uid ?? 0,
      peerName: displayNick.isNotEmpty ? displayNick : '${peer?.uid ?? ''}',
      peerAvatar: peer?.portrait ?? '',
    );
  }

  /// 兼容旧式 Map 传值。
  factory ChatArguments.fromMap(Map<dynamic, dynamic> raw) {
    int parseInt(dynamic value) {
      if (value is int) return value;
      if (value is num) return value.toInt();
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    String parseString(dynamic value) => value?.toString() ?? '';

    return ChatArguments(
      contactId: parseInt(raw['contactId']),
      peerUid: parseInt(raw['peerUid']),
      peerName: parseString(raw['peerName']),
      peerAvatar: parseString(raw['peerAvatar']),
    );
  }

  Map<String, dynamic> toMap() => <String, dynamic>{
    'contactId': contactId,
    'peerUid': peerUid,
    'peerName': peerName,
    'peerAvatar': peerAvatar,
  };
}
