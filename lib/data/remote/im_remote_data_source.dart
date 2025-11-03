import '../../core/http/request/im.dart' as req;
import '../models/im_models.dart' as im;

/// IM 远端数据源封装，集中处理所有 HTTP 调用，方便单元测试与日志打点。
class ImRemoteDataSource {
  const ImRemoteDataSource();

  Future<im.GetConversationListResponseData> fetchConversations({
    required int size,
    required int versionId,
    req.Direction direction = req.Direction.forward,
    int? lastBusType,
  }) {
    return req.ImRequest.contactFetch(
      size: size,
      versionId: versionId,
      direction: direction,
      lastBusType: lastBusType,
    );
  }

  Future<im.GetMessageListResponseData> fetchMessages({
    required int direction,
    required int msgId,
    required int size,
    required int peerId,
    num? contactId,
    im.IMSendMessageFrom? from,
  }) {
    return req.ImRequest.getMessageList(
      direction: direction,
      contactId: contactId,
      msgId: msgId,
      size: size,
      peerId: peerId,
      from: from,
    );
  }

  Future<im.ContactsMessageData> sendPeerMessage({
    required num? contactId,
    required Map<String, dynamic> content,
    required im.ContactsMessageType msgType,
    required num receiverUid,
    required im.IMSendMessageFrom from,
    String? roomId,
  }) {
    return req.ImRequest.sendPeerMessage(
      contactId: contactId,
      content: content,
      msgType: msgType,
      receiverUid: receiverUid,
      from: from,
      roomId: roomId,
    );
  }

  Future<im.ContactsMessageData> send1v1Message({
    num? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    int? from,
  }) {
    return req.ImRequest.send1v1PeerMessage(
      contactId: contactId,
      content: content,
      msgType: msgType,
      receiverUid: receiverUid,
      from: from,
    );
  }

  Future<void> clearUnread(num contactId) {
    return req.ImRequest.clearUnreadCount(contactId: contactId);
  }

  Future<void> clearAllUnread() {
    return req.ImRequest.clearAllUnreadCount();
  }

  Future<void> deleteConversation({required num contactId, int? peerId}) {
    return req.ImRequest.deleteConversation(
      contactId: contactId,
      peerId: peerId,
    ).then((_) => null);
  }

  Future<req.PeerConversationInfo> fetchPeerConversationInfo({
    required int uid,
    required int peerId,
  }) {
    return req.ImRequest.fetchPeerConversationInfo(uid: uid, peerId: peerId);
  }

  Future<void> sendReadReceipt({
    required num contactId,
    required int peerId,
    required int msgId,
  }) {
    return req.ImRequest.peerReadReceipt(
      contactId: contactId,
      peerId: peerId,
      msgId: msgId,
    ).then((_) => null);
  }
}
