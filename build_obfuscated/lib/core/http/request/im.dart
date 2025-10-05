import '../http_client.dart';
import '../endpoints.dart';
import '../../../data/models/im_models.dart' as im;

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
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

enum eZa4r4bT8tU2 {
  /// 向前
  ev81tanM3PRU,

  /// 向后
  evykEsvb74n8w,
}

class tk0AC5U5ij6 {
  static final tEeY76bzJVcw _f1x1vrbJSTVb = tEeY76bzJVcw();

  /// 拉取会话列表（typed 返回，失败抛异常）
  static Future<im.tAOuWXqCiidb> contactFetch({
    required int size,
    required int versionId,
    // 方向
    eZa4r4bT8tU2 direction = eZa4r4bT8tU2.ev81tanM3PRU,

    /// 最后一条消息的bus_type
    int? lastBusType,
  }) async {
    return _f1x1vrbJSTVb.postDataOrThrow<im.tAOuWXqCiidb>(
      txC3Sxbxq2mkb.contactFetch,
      data: {
        'size': size,
        'version_id': versionId,
        'direction': direction.index,
        'last_bus_type': lastBusType
      },
      fromJson: (p9hujFbuZNJQ) =>
          im.tAOuWXqCiidb.fromJson(p9hujFbuZNJQ as Map<String, dynamic>),
    );
  }

  /// 获取总会话/全局未读数
  static Future<im.td9UwjcYluAg> getUnreadTotal() async {
    return _f1x1vrbJSTVb.postDataOrThrow<im.td9UwjcYluAg>(
      txC3Sxbxq2mkb.unreadTotal,
      fromJson: (pMfAkmqxVLQ) =>
          im.td9UwjcYluAg.fromJson(pMfAkmqxVLQ as Map<String, dynamic>),
    );
  }

  /// 删除会话
  static Future<dynamic> deleteConversation(
      {required int contactId, int? peerId}) async {
    return _f1x1vrbJSTVb.postDataOrThrow<dynamic>(
      txC3Sxbxq2mkb.contactDelete,
      data: {'contact_id': contactId, if (peerId != null) 'peer_id': peerId},
      fromJson: (p2vR2KahfY) => p2vR2KahfY,
    );
  }

  /// 删除所有会话
  static Future<dynamic> deleteAllConversation() async {
    return _f1x1vrbJSTVb.postDataOrThrow<dynamic>(
      txC3Sxbxq2mkb.contactDeleteAll,
      fromJson: (puQNGIv2M9k) => puQNGIv2M9k,
    );
  }

  /// 置顶/取消置顶会话 type: 1-置顶 2-取消置顶
  static Future<dynamic> topConversation(
      {required int contactId, required int type}) async {
    return _f1x1vrbJSTVb.postDataOrThrow<dynamic>(
      txC3Sxbxq2mkb.contactTop,
      data: {'contact_id': contactId, 'type': type},
      fromJson: (pgxP5tVK3B2) => pgxP5tVK3B2,
    );
  }

  /// 清空会话未读数
  static Future<dynamic> clearUnreadCount({required int contactId}) async {
    return _f1x1vrbJSTVb.postDataOrThrow<dynamic>(
      txC3Sxbxq2mkb.unreadClear,
      data: {'contact_id': contactId},
      fromJson: (pjIXQ04LCdfb) => pjIXQ04LCdfb,
    );
  }

  /// 清空所有会话未读数
  static Future<dynamic> clearAllUnreadCount() async {
    return _f1x1vrbJSTVb.postDataOrThrow<dynamic>(
      txC3Sxbxq2mkb.unreadAllClear,
      fromJson: (pIcDVAbbCTzX) => pIcDVAbbCTzX,
    );
  }

  /// 清空会话消息
  static Future<dynamic> clearConversationMessage(
      {required int contactId}) async {
    return _f1x1vrbJSTVb.postDataOrThrow<dynamic>(
      txC3Sxbxq2mkb.contactClearMessage,
      data: {'contact_id': contactId},
      fromJson: (pkfJv9I5Wnib) => pkfJv9I5Wnib,
    );
  }

  /// 获取消息列表
  /// direction: 0-更老, 1-更新
  static Future<im.tYUPuRNTHcX> getMessageList({
    required int direction,
    int? contactId,
    required int msgId,
    required int size,
    required int peerId,
    int? from,
  }) async {
    return _f1x1vrbJSTVb.postDataOrThrow<im.tYUPuRNTHcX>(
      txC3Sxbxq2mkb.messageFetch,
      data: {
        'direction': direction,
        'contact_id': contactId,
        'msg_id': msgId,
        'size': size,
        'peer_id': peerId,
        if (from != null) 'from': from
      },
      fromJson: (p2maLAbDhMK3) =>
          im.tYUPuRNTHcX.fromJson(p2maLAbDhMK3 as Map<String, dynamic>),
    );
  }

  /// 发送单聊消息
  static Future<im.t8yqNAbBXR3d> sendPeerMessage({
    required int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    required int from,
    String? roomId,
  }) async {
    return _f1x1vrbJSTVb.postDataOrThrow<im.t8yqNAbBXR3d>(
      txC3Sxbxq2mkb.peerMessageSend,
      data: {
        'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        'from': from,
        if (roomId != null) 'room_id': roomId
      },
      fromJson: (peRKyzbTdJ5U) =>
          im.t8yqNAbBXR3d.fromJson(peRKyzbTdJ5U as Map<String, dynamic>),
    );
  }

  /// 查询关系对会话信息
  static Future<taSffQA4tGcb> contactPeerQuery(
      {required int uid, required int peerId}) async {
    return _f1x1vrbJSTVb.postDataOrThrow<taSffQA4tGcb>(
      txC3Sxbxq2mkb.contactPeerQuery,
      data: {'uid': uid, 'peer_id': peerId},
      fromJson: (pjso8rco2oR3) =>
          taSffQA4tGcb.fromJson(pjso8rco2oR3 as Map<String, dynamic>),
    );
  }

  /// 1v1 发送单聊消息
  static Future<im.t8yqNAbBXR3d> send1v1PeerMessage({
    int? contactId,
    required Map<String, dynamic> content,
    required int msgType,
    required int receiverUid,
    int? from,
  }) async {
    return _f1x1vrbJSTVb.postDataOrThrow<im.t8yqNAbBXR3d>(
      txC3Sxbxq2mkb.peer1v1MessageSend,
      data: {
        if (contactId != null) 'contact_id': contactId,
        'content': content,
        'msg_type': msgType,
        'receiver_uid': receiverUid,
        if (from != null) 'from': from,
      },
      fromJson: (pHcUHqbHdH9y) =>
          im.t8yqNAbBXR3d.fromJson(pHcUHqbHdH9y as Map<String, dynamic>),
    );
  }

  /// 单聊消息已读回执
  static Future<dynamic> peerReadReceipt({
    required int contactId,
    required int peerId,
    required int msgId,
  }) async {
    return _f1x1vrbJSTVb.postDataOrThrow<dynamic>(
      txC3Sxbxq2mkb.peerReadReceipt,
      data: {'contact_id': contactId, 'peer_id': peerId, 'msg_id': msgId},
      fromJson: (pcDdAHXdeWP) => pcDdAHXdeWP,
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
    return _f1x1vrbJSTVb.postDataOrThrow<dynamic>(
      txC3Sxbxq2mkb.videoMessageSend,
      data: {
        'msg_type': msgType,
        'content': content,
        'receiver_uid': receiverUid,
        'from': from,
        'live_id': liveId,
      },
      fromJson: (pmW0SqbBzj5b) => pmW0SqbBzj5b,
    );
  }

  /// 获取快捷语
  static Future<im.ttcFAB7ILAf> getQuickMessage({
    required int peerUid,
    required int pageType, // 1 - IM页 2 - 视频页
  }) async {
    return _f1x1vrbJSTVb.postDataOrThrow<im.ttcFAB7ILAf>(
      txC3Sxbxq2mkb.quickMessageQuery,
      data: {
        'peer_uid': peerUid,
        'page_type': pageType,
      },
      fromJson: (pcX6UpclJvZX) =>
          im.ttcFAB7ILAf.fromJson(pcX6UpclJvZX as Map<String, dynamic>),
    );
  }
}

/// 查询关系对会话信息响应
class taSffQA4tGcb {
  final int? contactId;
  final int? lastReadMsgId;
  final bool? isOfficial;

  const taSffQA4tGcb({this.contactId, this.lastReadMsgId, this.isOfficial});

  factory taSffQA4tGcb.fromJson(Map<String, dynamic> piqns6ba1ykgb) =>
      taSffQA4tGcb(
        contactId: piqns6ba1ykgb[_obfStr(<int>[
          7,
          48,
          65,
          184,
          88,
          223,
          165,
          236,
          50,
          176,
          69,
          178
        ], <int>[
          38,
          105,
          158,
          188,
          17,
          102,
          6,
          198,
          87,
          69
        ], <int>[
          35,
          211,
          187,
          43,
          153,
          83,
          250,
          116,
          179,
          142,
          172,
          171,
          22,
          179,
          47,
          248
        ])] as int?,
        lastReadMsgId: piqns6ba1ykgb[_obfStr(<int>[
          165,
          70,
          250,
          239,
          38,
          238,
          8,
          70,
          175,
          161,
          246,
          109
        ], <int>[
          123,
          242,
          51,
          47,
          17,
          120,
          34,
          145,
          52,
          241,
          174,
          71,
          181,
          94,
          148,
          53
        ], <int>[
          62,
          111,
          130,
          61,
          47,
          94,
          181,
          239,
          179,
          129,
          74,
          88,
          43,
          4,
          22,
          185
        ])] as int?,
        isOfficial: piqns6ba1ykgb[_obfStr(<int>[
          198,
          124,
          188,
          94,
          107,
          220,
          56,
          227,
          10,
          158,
          58,
          175
        ], <int>[
          82,
          175,
          116,
          230,
          201,
          146,
          163,
          24,
          206,
          164,
          197
        ], <int>[
          181,
          5,
          75,
          5,
          80,
          236,
          86,
          89,
          75,
          43,
          84,
          136,
          162,
          150,
          2,
          171
        ])] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'contact_id': contactId,
        'last_read_msg_id': lastReadMsgId,
        'is_official': isOfficial,
      };
}
