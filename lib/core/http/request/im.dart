import '../../../data/models/im_models.dart';
import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/im_models.dart' as im;

/// 快捷语所在页面类型
enum QuickMessagePageType {
  /// IM 聊天页
  im(1),

  /// 视频通话页
  video(2);

  const QuickMessagePageType(this.value);
  final int value;
}

enum Direction {
  /// 向前
  forward,

  /// 向后
  backward,
}

class ImRequest {
  static final HttpClient _httpClient = HttpClient();

  /// 拉取会话列表（typed 返回，失败抛异常）
  static Future<im.GetConversationListResponseData> contactFetch({
    required int size,
    required int versionId,
    // 方向
    Direction direction = Direction.forward,

    /// 最后一条消息的bus_type
    int? lastBusType,
  }) async {
    return _httpClient.postDataOrThrow<im.GetConversationListResponseData>(
      ImEndpoints.contactFetch,
      data: {
        'size': size,
        'version_id': versionId,
        'direction': direction.index,
        'last_bus_type': lastBusType,
      },
      fromJson: (d) => im.GetConversationListResponseData.fromJson(
        d as Map<String, dynamic>,
      ),
    );
  }

  /// 获取总会话/全局未读数
  static Future<im.GetUnreadCountResponseData> getUnreadTotal() async {
    return _httpClient.postDataOrThrow<im.GetUnreadCountResponseData>(
      ImEndpoints.unreadTotal,
      fromJson: (d) =>
          im.GetUnreadCountResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 删除会话
  static Future<dynamic> deleteConversation({
    required num contactId,
    int? peerId,
  }) async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.contactDelete,
      data: {'contact_id': contactId, if (peerId != null) 'peer_id': peerId},
      fromJson: (d) => d,
    );
  }

  /// 删除所有会话
  static Future<dynamic> deleteAllConversation() async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.contactDeleteAll,
      fromJson: (d) => d,
    );
  }

  /// 置顶/取消置顶会话 type: 1-置顶 2-取消置顶
  static Future<dynamic> topConversation({
    required int contactId,
    required int type,
  }) async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.contactTop,
      data: {'contact_id': contactId, 'type': type},
      fromJson: (d) => d,
    );
  }

  /// 清空会话未读数
  static Future<dynamic> clearUnreadCount({required num contactId}) async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.unreadClear,
      data: {'contact_id': contactId},
      fromJson: (d) => d,
    );
  }

  /// 清空所有会话未读数
  static Future<dynamic> clearAllUnreadCount() async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.unreadAllClear,
      fromJson: (d) => d,
    );
  }

  /// 清空会话消息
  static Future<dynamic> clearConversationMessage({
    required num contactId,
  }) async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.contactClearMessage,
      data: {'contact_id': contactId},
      fromJson: (d) => d,
    );
  }

  /// 获取消息列表
  /// direction: 0-更老, 1-更新
  static Future<im.GetMessageListResponseData> getMessageList({
    required int direction,
    num? contactId,
    required int msgId,
    required int size,
    required int peerId,
    IMSendMessageFrom? from,
  }) async {
    return _httpClient.postDataOrThrow<im.GetMessageListResponseData>(
      ImEndpoints.messageFetch,
      data: {
        'direction': direction,
        'contact_id': contactId,
        'msg_id': msgId,
        'size': size,
        'peer_id': peerId,
        if (from != null) 'from': from.value,
      },
      fromJson: (d) =>
          im.GetMessageListResponseData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 发送单聊消息
  static Future<im.ContactsMessageData> sendPeerMessage({
    required num? contactId,
    required Map<String, dynamic> content,
    required ContactsMessageType msgType,
    required num receiverUid,
    required IMSendMessageFrom from,
    String? roomId,
  }) async {
    return _httpClient.postDataOrThrow<im.ContactsMessageData>(
      ImEndpoints.peerMessageSend,
      data: {
        'contact_id': contactId,
        'content': content,
        'msg_type': msgType.value,
        'receiver_uid': receiverUid,
        'from': from.value,
        if (roomId != null) 'room_id': roomId,
      },
      fromJson: (d) =>
          im.ContactsMessageData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 获取与指定用户的会话信息
  static Future<PeerConversationInfo> fetchPeerConversationInfo({
    required int uid,
    required int peerId,
  }) async {
    return _httpClient.postDataOrThrow<PeerConversationInfo>(
      ImEndpoints.contactPeerQuery,
      data: {'uid': uid, 'peer_id': peerId},
      fromJson: (d) => PeerConversationInfo.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 1v1 发送单聊消息
  static Future<im.ContactsMessageData> send1v1PeerMessage({
    num? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    int? from,
  }) async {
    return _httpClient.postDataOrThrow<im.ContactsMessageData>(
      ImEndpoints.peer1v1MessageSend,
      data: {
        if (contactId != null) 'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        if (from != null) 'from': from,
      },
      fromJson: (d) =>
          im.ContactsMessageData.fromJson(d as Map<String, dynamic>),
    );
  }

  /// 单聊消息已读回执
  static Future<dynamic> peerReadReceipt({
    required num contactId,
    required int peerId,
    required int msgId,
  }) async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.peerReadReceipt,
      data: {'contact_id': contactId, 'peer_id': peerId, 'msg_id': msgId},
      fromJson: (d) => d,
    );
  }

  /// 视频 IM 发送消息
  static Future<dynamic> sendVideoMessage({
    required int msgType,
    required Map<String, dynamic> content,
    required int receiverUid,
    required int from,
    required String liveId,
  }) async {
    return _httpClient.postDataOrThrow<dynamic>(
      ImEndpoints.videoMessageSend,
      data: {
        'msg_type': msgType,
        'content': content,
        'receiver_uid': receiverUid,
        'from': from,
        'live_id': liveId,
      },
      fromJson: (d) => d,
    );
  }

  /// 获取快捷语
  static Future<im.GetQuickMessageResponseData> getQuickMessage({
    required int peerUid,
    required QuickMessagePageType pageType,
  }) async {
    return _httpClient.postDataOrThrow<im.GetQuickMessageResponseData>(
      ImEndpoints.quickMessageQuery,
      data: {'peer_uid': peerUid, 'page_type': pageType.value},
      fromJson: (d) =>
          im.GetQuickMessageResponseData.fromJson(d as Map<String, dynamic>),
    );
  }
}

/// 查询关系对会话信息响应
class PeerConversationInfo {
  /// 联系人ID
  final int? contactId;

  /// 最后已读消息ID
  final int? lastReadMsgId;

  /// 是否为官方账号
  final bool? isOfficial;

  const PeerConversationInfo({
    this.contactId,
    this.lastReadMsgId,
    this.isOfficial,
  });

  factory PeerConversationInfo.fromJson(Map<String, dynamic> json) =>
      PeerConversationInfo(
        contactId: json['contact_id'] as int?,
        lastReadMsgId: json['last_read_msg_id'] as int?,
        isOfficial: json['is_official'] as bool?,
      );

  Map<String, dynamic> toJson() => {
    'contact_id': contactId,
    'last_read_msg_id': lastReadMsgId,
    'is_official': isOfficial,
  };
}
