import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/im_models.dart' as im;

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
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

enum e7EMEvbwXBK3 {
  /// 向前
  evqUQFFkqIww,

  /// 向后
  evqbKJqb6PaPt,
}

class tl3EOiHMHtn {
  static final tOesmscLzKxgb _fZU3mJblpnNK = tOesmscLzKxgb();

  /// 拉取会话列表（typed 返回，失败抛异常）
  static Future<im.tbKv9pFBCfJ> contactFetch({
    required int size,
    required int versionId,
    // 方向
    e7EMEvbwXBK3 direction = e7EMEvbwXBK3.evqUQFFkqIww,

    /// 最后一条消息的bus_type
    int? lastBusType,
  }) async {
    return _fZU3mJblpnNK.postDataOrThrow<im.tbKv9pFBCfJ>(
      tWzHxjcneKLW.contactFetch,
      data: {
        'size': size,
        'version_id': versionId,
        'direction': direction.index,
        'last_bus_type': lastBusType
      },
      fromJson: (pEvNyobDnLTu) =>
          im.tbKv9pFBCfJ.fromJson(pEvNyobDnLTu as Map<String, dynamic>),
    );
  }

  /// 获取总会话/全局未读数
  static Future<im.tiwDg3b0N6Kz> getUnreadTotal() async {
    return _fZU3mJblpnNK.postDataOrThrow<im.tiwDg3b0N6Kz>(
      tWzHxjcneKLW.unreadTotal,
      fromJson: (pcYYYLJEV5y) =>
          im.tiwDg3b0N6Kz.fromJson(pcYYYLJEV5y as Map<String, dynamic>),
    );
  }

  /// 删除会话
  static Future<dynamic> deleteConversation(
      {required int contactId, int? peerId}) async {
    return _fZU3mJblpnNK.postDataOrThrow<dynamic>(
      tWzHxjcneKLW.contactDelete,
      data: {'contact_id': contactId, if (peerId != null) 'peer_id': peerId},
      fromJson: (p8YAPcbwEDSP) => p8YAPcbwEDSP,
    );
  }

  /// 删除所有会话
  static Future<dynamic> deleteAllConversation() async {
    return _fZU3mJblpnNK.postDataOrThrow<dynamic>(
      tWzHxjcneKLW.contactDeleteAll,
      fromJson: (pC71odbXEoil) => pC71odbXEoil,
    );
  }

  /// 置顶/取消置顶会话 type: 1-置顶 2-取消置顶
  static Future<dynamic> topConversation(
      {required int contactId, required int type}) async {
    return _fZU3mJblpnNK.postDataOrThrow<dynamic>(
      tWzHxjcneKLW.contactTop,
      data: {'contact_id': contactId, 'type': type},
      fromJson: (pFYKEdssEl5) => pFYKEdssEl5,
    );
  }

  /// 清空会话未读数
  static Future<dynamic> clearUnreadCount({required int contactId}) async {
    return _fZU3mJblpnNK.postDataOrThrow<dynamic>(
      tWzHxjcneKLW.unreadClear,
      data: {'contact_id': contactId},
      fromJson: (p3ERTTQnBmgb) => p3ERTTQnBmgb,
    );
  }

  /// 清空所有会话未读数
  static Future<dynamic> clearAllUnreadCount() async {
    return _fZU3mJblpnNK.postDataOrThrow<dynamic>(
      tWzHxjcneKLW.unreadAllClear,
      fromJson: (pMTOQicPxkUW) => pMTOQicPxkUW,
    );
  }

  /// 清空会话消息
  static Future<dynamic> clearConversationMessage(
      {required int contactId}) async {
    return _fZU3mJblpnNK.postDataOrThrow<dynamic>(
      tWzHxjcneKLW.contactClearMessage,
      data: {'contact_id': contactId},
      fromJson: (ph8uLab5d3Yx) => ph8uLab5d3Yx,
    );
  }

  /// 获取消息列表
  /// direction: 0-更老, 1-更新
  static Future<im.tIkLCqQs9aK> getMessageList({
    required int direction,
    int? contactId,
    required int msgId,
    required int size,
    required int peerId,
    int? from,
  }) async {
    return _fZU3mJblpnNK.postDataOrThrow<im.tIkLCqQs9aK>(
      tWzHxjcneKLW.messageFetch,
      data: {
        'direction': direction,
        'contact_id': contactId,
        'msg_id': msgId,
        'size': size,
        'peer_id': peerId,
        if (from != null) 'from': from
      },
      fromJson: (pWIX6qbY6VZhb) =>
          im.tIkLCqQs9aK.fromJson(pWIX6qbY6VZhb as Map<String, dynamic>),
    );
  }

  /// 发送单聊消息
  static Future<im.t53aMXbuB4sB> sendPeerMessage({
    required int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    required int from,
    String? roomId,
  }) async {
    return _fZU3mJblpnNK.postDataOrThrow<im.t53aMXbuB4sB>(
      tWzHxjcneKLW.peerMessageSend,
      data: {
        'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        'from': from,
        if (roomId != null) 'room_id': roomId
      },
      fromJson: (p5pWmWbXIQqI) =>
          im.t53aMXbuB4sB.fromJson(p5pWmWbXIQqI as Map<String, dynamic>),
    );
  }

  /// 查询关系对会话信息
  static Future<t2Qq4GL3JO2> contactPeerQuery(
      {required int uid, required int peerId}) async {
    return _fZU3mJblpnNK.postDataOrThrow<t2Qq4GL3JO2>(
      tWzHxjcneKLW.contactPeerQuery,
      data: {'uid': uid, 'peer_id': peerId},
      fromJson: (p0yZU9bGEVRf) =>
          t2Qq4GL3JO2.fromJson(p0yZU9bGEVRf as Map<String, dynamic>),
    );
  }

  /// 1v1 发送单聊消息
  static Future<im.t53aMXbuB4sB> send1v1PeerMessage({
    int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    int? from,
  }) async {
    return _fZU3mJblpnNK.postDataOrThrow<im.t53aMXbuB4sB>(
      tWzHxjcneKLW.peer1v1MessageSend,
      data: {
        if (contactId != null) 'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        if (from != null) 'from': from,
      },
      fromJson: (pGpPESbWWdms) =>
          im.t53aMXbuB4sB.fromJson(pGpPESbWWdms as Map<String, dynamic>),
    );
  }

  /// 单聊消息已读回执
  static Future<dynamic> peerReadReceipt({
    required int contactId,
    required int peerId,
    required int msgId,
  }) async {
    return _fZU3mJblpnNK.postDataOrThrow<dynamic>(
      tWzHxjcneKLW.peerReadReceipt,
      data: {'contact_id': contactId, 'peer_id': peerId, 'msg_id': msgId},
      fromJson: (pLlNWVFKWpfb) => pLlNWVFKWpfb,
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
    return _fZU3mJblpnNK.postDataOrThrow<dynamic>(
      tWzHxjcneKLW.videoMessageSend,
      data: {
        'msg_type': msgType,
        'content': content,
        'receiver_uid': receiverUid,
        'from': from,
        'live_id': liveId,
      },
      fromJson: (pb6XhpcEBOIb) => pb6XhpcEBOIb,
    );
  }

  /// 获取快捷语
  static Future<im.tJ8p4fbzeANd> getQuickMessage({
    required int peerUid,
    required int pageType, // 1 - IM页 2 - 视频页
  }) async {
    return _fZU3mJblpnNK.postDataOrThrow<im.tJ8p4fbzeANd>(
      tWzHxjcneKLW.quickMessageQuery,
      data: {
        'peer_uid': peerUid,
        'page_type': pageType,
      },
      fromJson: (p1hJhicDCDDw) =>
          im.tJ8p4fbzeANd.fromJson(p1hJhicDCDDw as Map<String, dynamic>),
    );
  }
}

/// 查询关系对会话信息响应
class t2Qq4GL3JO2 {
  final int? contactId;
  final int? lastReadMsgId;
  final bool? isOfficial;

  const t2Qq4GL3JO2({this.contactId, this.lastReadMsgId, this.isOfficial});

  factory t2Qq4GL3JO2.fromJson(Map<String, dynamic> p0DgNyb4U7Bc) =>
      t2Qq4GL3JO2(
        contactId: p0DgNyb4U7Bc[_obfStr(<int>[
          161,
          238,
          217,
          80,
          148,
          73,
          210,
          122,
          95,
          21,
          59,
          0
        ], <int>[
          6,
          23,
          181,
          10,
          52,
          221,
          93,
          201,
          39,
          90
        ], <int>[
          132,
          209,
          211,
          94,
          45,
          171,
          60,
          84,
          185,
          166,
          64,
          180,
          58,
          230,
          43,
          41
        ])] as int?,
        lastReadMsgId: p0DgNyb4U7Bc[_obfStr(<int>[
          191,
          189,
          103,
          72,
          100,
          215,
          185,
          17,
          79,
          246,
          20,
          85
        ], <int>[
          202,
          155,
          91,
          195,
          21,
          153,
          143,
          210,
          73,
          116,
          81,
          24,
          252,
          35,
          238,
          98
        ], <int>[
          9,
          76,
          251,
          255,
          233,
          53,
          114,
          19,
          43,
          245,
          82,
          138,
          240,
          194,
          79,
          80
        ])] as int?,
        isOfficial: p0DgNyb4U7Bc[_obfStr(<int>[
          201,
          249,
          208,
          236,
          155,
          101,
          114,
          72,
          43,
          62,
          212,
          191
        ], <int>[
          92,
          86,
          30,
          115,
          182,
          90,
          91,
          55,
          242,
          10,
          107
        ], <int>[
          51,
          190,
          195,
          121,
          49,
          186,
          145,
          200,
          106,
          156,
          96,
          160,
          170,
          166,
          235,
          224
        ])] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'contact_id': contactId,
        'last_read_msg_id': lastReadMsgId,
        'is_official': isOfficial,
      };
}
