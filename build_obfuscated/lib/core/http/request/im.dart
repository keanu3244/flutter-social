import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/im_models.dart' as im;

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}

enum ezbgwacOsAfz {
  /// 向前
  evLs6JohLYYu,

  /// 向后
  evQH06zbktYUX,
}

class tXfwIhHcdz1 {
  static final twC25AbbdGjj _fcO8D1b8Mupn = twC25AbbdGjj();

  /// 拉取会话列表（typed 返回，失败抛异常）
  static Future<im.tyn20WeTBkjb> contactFetch({
    required int size,
    required int versionId,
    // 方向
    ezbgwacOsAfz direction = ezbgwacOsAfz.evLs6JohLYYu,

    /// 最后一条消息的bus_type
    int? lastBusType,
  }) async {
    return _fcO8D1b8Mupn.postDataOrThrow<im.tyn20WeTBkjb>(
      tX0fypb1Oy6y.contactFetch,
      data: {
        'size': size,
        'version_id': versionId,
        'direction': direction.index,
        'last_bus_type': lastBusType
      },
      fromJson: (pwyTGCbSvQXH) =>
          im.tyn20WeTBkjb.fromJson(pwyTGCbSvQXH as Map<String, dynamic>),
    );
  }

  /// 获取总会话/全局未读数
  static Future<im.tgjjYzbkenbC> getUnreadTotal() async {
    return _fcO8D1b8Mupn.postDataOrThrow<im.tgjjYzbkenbC>(
      tX0fypb1Oy6y.unreadTotal,
      fromJson: (p0vzeonJ6NC) =>
          im.tgjjYzbkenbC.fromJson(p0vzeonJ6NC as Map<String, dynamic>),
    );
  }

  /// 删除会话
  static Future<dynamic> deleteConversation(
      {required int contactId, int? peerId}) async {
    return _fcO8D1b8Mupn.postDataOrThrow<dynamic>(
      tX0fypb1Oy6y.contactDelete,
      data: {'contact_id': contactId, if (peerId != null) 'peer_id': peerId},
      fromJson: (p4JINYq3zAz) => p4JINYq3zAz,
    );
  }

  /// 删除所有会话
  static Future<dynamic> deleteAllConversation() async {
    return _fcO8D1b8Mupn.postDataOrThrow<dynamic>(
      tX0fypb1Oy6y.contactDeleteAll,
      fromJson: (pxKs0Mlevgc) => pxKs0Mlevgc,
    );
  }

  /// 置顶/取消置顶会话 type: 1-置顶 2-取消置顶
  static Future<dynamic> topConversation(
      {required int contactId, required int type}) async {
    return _fcO8D1b8Mupn.postDataOrThrow<dynamic>(
      tX0fypb1Oy6y.contactTop,
      data: {'contact_id': contactId, 'type': type},
      fromJson: (p0fIkJMiobe) => p0fIkJMiobe,
    );
  }

  /// 清空会话未读数
  static Future<dynamic> clearUnreadCount({required int contactId}) async {
    return _fcO8D1b8Mupn.postDataOrThrow<dynamic>(
      tX0fypb1Oy6y.unreadClear,
      data: {'contact_id': contactId},
      fromJson: (ptHInR5wuphb) => ptHInR5wuphb,
    );
  }

  /// 清空所有会话未读数
  static Future<dynamic> clearAllUnreadCount() async {
    return _fcO8D1b8Mupn.postDataOrThrow<dynamic>(
      tX0fypb1Oy6y.unreadAllClear,
      fromJson: (pmMGupcbUmx8) => pmMGupcbUmx8,
    );
  }

  /// 清空会话消息
  static Future<dynamic> clearConversationMessage(
      {required int contactId}) async {
    return _fcO8D1b8Mupn.postDataOrThrow<dynamic>(
      tX0fypb1Oy6y.contactClearMessage,
      data: {'contact_id': contactId},
      fromJson: (pLE4scB56Iab) => pLE4scB56Iab,
    );
  }

  /// 获取消息列表
  /// direction: 0-更老, 1-更新
  static Future<im.ti8PQzxoZchb> getMessageList({
    required int direction,
    int? contactId,
    required int msgId,
    required int size,
    required int peerId,
    int? from,
  }) async {
    return _fcO8D1b8Mupn.postDataOrThrow<im.ti8PQzxoZchb>(
      tX0fypb1Oy6y.messageFetch,
      data: {
        'direction': direction,
        'contact_id': contactId,
        'msg_id': msgId,
        'size': size,
        'peer_id': peerId,
        if (from != null) 'from': from
      },
      fromJson: (psmHeqbFs5PP) =>
          im.ti8PQzxoZchb.fromJson(psmHeqbFs5PP as Map<String, dynamic>),
    );
  }

  /// 发送单聊消息
  static Future<im.tzCnFmcD1pVR> sendPeerMessage({
    required int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    required int from,
    String? roomId,
  }) async {
    return _fcO8D1b8Mupn.postDataOrThrow<im.tzCnFmcD1pVR>(
      tX0fypb1Oy6y.peerMessageSend,
      data: {
        'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        'from': from,
        if (roomId != null) 'room_id': roomId
      },
      fromJson: (pq22upb5Qjn3) =>
          im.tzCnFmcD1pVR.fromJson(pq22upb5Qjn3 as Map<String, dynamic>),
    );
  }

  /// 查询关系对会话信息
  static Future<tiCY6hQyTkk> contactPeerQuery(
      {required int uid, required int peerId}) async {
    return _fcO8D1b8Mupn.postDataOrThrow<tiCY6hQyTkk>(
      tX0fypb1Oy6y.contactPeerQuery,
      data: {'uid': uid, 'peer_id': peerId},
      fromJson: (pLnguAbJaX3b) =>
          tiCY6hQyTkk.fromJson(pLnguAbJaX3b as Map<String, dynamic>),
    );
  }

  /// 1v1 发送单聊消息
  static Future<im.tzCnFmcD1pVR> send1v1PeerMessage({
    int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    int? from,
  }) async {
    return _fcO8D1b8Mupn.postDataOrThrow<im.tzCnFmcD1pVR>(
      tX0fypb1Oy6y.peer1v1MessageSend,
      data: {
        if (contactId != null) 'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        if (from != null) 'from': from,
      },
      fromJson: (pYAC1Zbq6aykb) =>
          im.tzCnFmcD1pVR.fromJson(pYAC1Zbq6aykb as Map<String, dynamic>),
    );
  }

  /// 单聊消息已读回执
  static Future<dynamic> peerReadReceipt({
    required int contactId,
    required int peerId,
    required int msgId,
  }) async {
    return _fcO8D1b8Mupn.postDataOrThrow<dynamic>(
      tX0fypb1Oy6y.peerReadReceipt,
      data: {'contact_id': contactId, 'peer_id': peerId, 'msg_id': msgId},
      fromJson: (pBguum9s1A7) => pBguum9s1A7,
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
    return _fcO8D1b8Mupn.postDataOrThrow<dynamic>(
      tX0fypb1Oy6y.videoMessageSend,
      data: {
        'msg_type': msgType,
        'content': content,
        'receiver_uid': receiverUid,
        'from': from,
        'live_id': liveId,
      },
      fromJson: (pukOYrbSApmF) => pukOYrbSApmF,
    );
  }

  /// 获取快捷语
  static Future<im.tKvJlHFlQL7> getQuickMessage({
    required int peerUid,
    required int pageType, // 1 - IM页 2 - 视频页
  }) async {
    return _fcO8D1b8Mupn.postDataOrThrow<im.tKvJlHFlQL7>(
      tX0fypb1Oy6y.quickMessageQuery,
      data: {
        'peer_uid': peerUid,
        'page_type': pageType,
      },
      fromJson: (p6YkSxbw9HvX) =>
          im.tKvJlHFlQL7.fromJson(p6YkSxbw9HvX as Map<String, dynamic>),
    );
  }
}

/// 查询关系对会话信息响应
class tiCY6hQyTkk {
  final int? contactId;
  final int? lastReadMsgId;
  final bool? isOfficial;

  const tiCY6hQyTkk({this.contactId, this.lastReadMsgId, this.isOfficial});

  factory tiCY6hQyTkk.fromJson(Map<String, dynamic> p9tyQDbK22uj) =>
      tiCY6hQyTkk(
        contactId: p9tyQDbK22uj[_obfStr(<int>[
          52,
          111,
          51,
          191,
          179,
          25,
          173,
          248,
          127,
          210,
          119,
          183
        ], <int>[
          156,
          108,
          245,
          70,
          136,
          77,
          235,
          67,
          21,
          182
        ], <int>[
          109,
          73,
          15,
          186,
          52,
          57,
          93,
          46,
          205,
          175,
          252,
          154,
          215,
          250,
          198,
          187
        ])] as int?,
        lastReadMsgId: p9tyQDbK22uj[_obfStr(<int>[
          34,
          33,
          128,
          123,
          74,
          213,
          204,
          232,
          233,
          130,
          119,
          96
        ], <int>[
          157,
          83,
          164,
          232,
          50,
          21,
          243,
          45,
          140,
          154,
          47,
          6,
          190,
          19,
          176,
          211
        ], <int>[
          251,
          31,
          52,
          238,
          102,
          99,
          88,
          166,
          110,
          4,
          160,
          77,
          104,
          154,
          136,
          180
        ])] as int?,
        isOfficial: p9tyQDbK22uj[_obfStr(<int>[
          36,
          70,
          28,
          116,
          218,
          6,
          185,
          173,
          145,
          76,
          105,
          107
        ], <int>[
          148,
          195,
          17,
          96,
          173,
          107,
          121,
          108,
          224,
          242,
          37
        ], <int>[
          108,
          215,
          196,
          51,
          68,
          227,
          244,
          169,
          31,
          147,
          209,
          250,
          88,
          209,
          83,
          18
        ])] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'contact_id': contactId,
        'last_read_msg_id': lastReadMsgId,
        'is_official': isOfficial,
      };
}
