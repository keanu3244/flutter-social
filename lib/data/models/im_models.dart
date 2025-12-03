// IM 相关数据模型（由 TS 接口转为 Dart）
// 说明：字段尽量与后端返回保持一致，均为可选，便于兼容

import 'dart:collection';

import 'package:get/get.dart';
import 'package:inke_1v1_demo/i18n/translation_keys.dart';
import 'package:inke_1v1_demo/i18n/translation_service.dart';

import 'user_models.dart';

// 获取快捷语返回数据
class GetQuickMessageResponseData {
  // 其它动态键值：任意 key -> 文本数组
  final Map<String, List<String>> entries;
  final List<String>? arText;
  final List<String>? enText;
  final List<String>? zhText;
  final List<String>? hiText;
  final List<String>? deText;
  final List<String>? frText;
  final List<String>? esText;
  final List<String>? ptText;

  const GetQuickMessageResponseData({
    required this.entries,
    this.arText,
    this.enText,
    this.zhText,
    this.hiText,
    this.deText,
    this.frText,
    this.esText,
    this.ptText,
  });

  factory GetQuickMessageResponseData.fromJson(Map<String, dynamic> json) {
    final map = <String, List<String>>{};
    for (final e in json.entries) {
      final v = e.value;
      if (v is List) {
        map[e.key] = v.map((x) => x.toString()).toList();
      }
    }
    return GetQuickMessageResponseData(
      entries: map,
      arText: (json['ar_text'] as List?)?.map((e) => e.toString()).toList(),
      enText: (json['en_text'] as List?)?.map((e) => e.toString()).toList(),
      zhText: (json['zh_text'] as List?)?.map((e) => e.toString()).toList(),
      hiText: (json['hi_text'] as List?)?.map((e) => e.toString()).toList(),
      deText: (json['de_text'] as List?)?.map((e) => e.toString()).toList(),
      frText: (json['fr_text'] as List?)?.map((e) => e.toString()).toList(),
      esText: (json['es_text'] as List?)?.map((e) => e.toString()).toList(),
      ptText: (json['pt_text'] as List?)?.map((e) => e.toString()).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    ...entries,
    if (arText != null) 'ar_text': arText,
    if (enText != null) 'en_text': enText,
    if (zhText != null) 'zh_text': zhText,
    if (hiText != null) 'hi_text': hiText,
    if (deText != null) 'de_text': deText,
    if (frText != null) 'fr_text': frText,
    if (esText != null) 'es_text': esText,
    if (ptText != null) 'pt_text': ptText,
  };
}

extension GetQuickMessageResponseDataLangExtension
    on GetQuickMessageResponseData {
  /// 根据当前语言返回对应快捷语列表，若缺失则回退到英文，再次回退到全部候选。
  List<String> get showLang {
    final LinkedHashSet<String> result = LinkedHashSet<String>();

    void addAll(List<String>? source) {
      if (source == null) return;
      for (final String item in source) {
        final String trimmed = item.trim();
        if (trimmed.isNotEmpty) {
          result.add(trimmed);
        }
      }
    }

    final String normalized = _normalizeLocaleCodeForQuickMessages(
      TranslationService.to.currentLanguage,
    );
    addAll(_valueListForLanguage(this, normalized));

    if (result.isEmpty) {
      addAll(enText);
    }

    if (result.isEmpty) {
      for (final List<String> values in entries.values) {
        addAll(values);
      }
    }

    return result.toList(growable: false);
  }
}

String _normalizeLocaleCodeForQuickMessages(String? code) {
  if (code == null || code.isEmpty) return '';
  final String lower = code.toLowerCase();
  final int dashIndex = lower.indexOf('-');
  final int underscoreIndex = lower.indexOf('_');
  int cutIndex = lower.length;
  if (dashIndex != -1 && dashIndex < cutIndex) {
    cutIndex = dashIndex;
  }
  if (underscoreIndex != -1 && underscoreIndex < cutIndex) {
    cutIndex = underscoreIndex;
  }
  return lower.substring(0, cutIndex);
}

List<String>? _valueListForLanguage(
  GetQuickMessageResponseData data,
  String normalizedCode,
) {
  switch (normalizedCode) {
    case 'ar':
      return data.arText;
    case 'en':
      return data.enText;
    case 'zh':
      return data.zhText;
    case 'hi':
      return data.hiText;
    case 'de':
      return data.deText;
    case 'fr':
      return data.frText;
    case 'es':
      return data.esText;
    case 'pt':
      return data.ptText;
    default:
      return data.entries['${normalizedCode}_text'];
  }
}

class GetUnreadCountResponseData {
  final int? num;
  const GetUnreadCountResponseData({this.num});

  factory GetUnreadCountResponseData.fromJson(Map<String, dynamic> json) =>
      GetUnreadCountResponseData(num: json['num'] as int?);

  Map<String, dynamic> toJson() => {'num': num};
}

// 会话是否有更多（1 有更多 0 没有更多）
enum ContactsHasMore {
  yes(1),
  no(0);

  final int value;
  const ContactsHasMore(this.value);

  static ContactsHasMore? fromJson(dynamic v) {
    if (v is int) {
      return v == 1 ? ContactsHasMore.yes : ContactsHasMore.no;
    }
    return null;
  }
}

class GetConversationListResponseData {
  final List<ContactsData>? contacts;
  final ContactsHasMore? hasMore;
  final int? nextBusType;
  final int? nextVersionId;

  const GetConversationListResponseData({
    this.contacts,
    this.hasMore,
    this.nextBusType,
    this.nextVersionId,
  });

  factory GetConversationListResponseData.fromJson(Map<String, dynamic> json) =>
      GetConversationListResponseData(
        contacts: (json['contacts'] as List?)
            ?.map((e) => ContactsData.fromJson(e as Map<String, dynamic>))
            .toList(),
        hasMore: ContactsHasMore.fromJson(json['has_more']),
        nextBusType: json['next_bus_type'] as int?,
        nextVersionId: json['next_version_id'] as int?,
      );

  Map<String, dynamic> toJson() => {
    'contacts': contacts?.map((e) => e.toJson()).toList(),
    'has_more': hasMore?.value,
    'next_bus_type': nextBusType,
    'next_version_id': nextVersionId,
  };
}

class GetMessageListResponseData {
  final List<ContactsMessageData>? list;
  final int? hasMore; // 1 有更多 0 没有更多
  final int? nextVersionId;

  const GetMessageListResponseData({
    this.list,
    this.hasMore,
    this.nextVersionId,
  });

  factory GetMessageListResponseData.fromJson(Map<String, dynamic> json) =>
      GetMessageListResponseData(
        list: (json['list'] as List?)
            ?.map(
              (e) => ContactsMessageData.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
        hasMore: json['has_more'] as int?,
        nextVersionId: json['next_version_id'] as int?,
      );

  Map<String, dynamic> toJson() => {
    'list': list?.map((e) => e.toJson()).toList(),
    'has_more': hasMore,
    'next_version_id': nextVersionId,
  };
}

// 1 单聊 2 群聊
enum ContactType {
  single(1),
  group(2);

  final int value;
  const ContactType(this.value);

  static ContactType? fromJson(dynamic v) {
    if (v is int) {
      return v == 2 ? ContactType.group : ContactType.single;
    }
    return null;
  }
}

class ContactsData {
  final num? contactId;
  final ContactType? contactType;
  final int? contactBusType;
  final ContactsPeerUserData? peerUser;
  final int? versionId;
  final int? updateTime;
  final int? updateTimeMs;
  final ContactsMessageData? lastMsg;
  final int? unreadGiftCount;
  final int? unreadCount;
  final String? unreadContent;
  final bool? isOfficial;

  const ContactsData({
    this.contactId,
    this.contactType,
    this.contactBusType,
    this.peerUser,
    this.versionId,
    this.updateTime,
    this.updateTimeMs,
    this.lastMsg,
    this.unreadGiftCount,
    this.unreadCount,
    this.unreadContent,
    this.isOfficial,
  });

  factory ContactsData.fromJson(Map<String, dynamic> json) => ContactsData(
    contactId: json['contact_id'] as num?,
    contactType: ContactType.fromJson(json['contact_type']),
    contactBusType: json['contact_bus_type'] as int?,
    peerUser: json['peer_user'] == null
        ? null
        : ContactsPeerUserData.fromJson(
            json['peer_user'] as Map<String, dynamic>,
          ),
    versionId: json['version_id'] as int?,
    updateTime: json['update_time'] as int?,
    updateTimeMs: json['update_time_ms'] as int?,
    lastMsg: json['last_msg'] == null
        ? null
        : ContactsMessageData.fromJson(
            json['last_msg'] as Map<String, dynamic>,
          ),
    unreadGiftCount: json['unread_gift_count'] as int?,
    unreadCount: json['unread_count'] as int?,
    unreadContent: json['unread_content']?.toString(),
    isOfficial: json['is_official'] as bool?,
  );

  Map<String, dynamic> toJson() => {
    'contact_id': contactId,
    'contact_type': contactType?.value,
    'contact_bus_type': contactBusType,
    'peer_user': peerUser?.toJson(),
    'version_id': versionId,
    'update_time': updateTime,
    'update_time_ms': updateTimeMs,
    'last_msg': lastMsg?.toJson(),
    'unread_gift_count': unreadGiftCount,
    'unread_count': unreadCount,
    'unread_content': unreadContent,
    'is_official': isOfficial,
  };
}

extension GetShowTextExtension on ContactsData {
  /// 显示会话的描述信息
  String get showTextContent {
    final ContactsMessageData? message = lastMsg;
    if (message == null) return '';
    final ContactsMessageType? type = message.msgType;
    if (type == null) return '';
    switch (type) {
      case ContactsMessageType.text:
        final String? text = message.content?.textContent?.content?.trim();
        return text?.isNotEmpty == true ? text! : '';
      case ContactsMessageType.image:
        return TranslationKeys.msgTypeImage.tr;
      case ContactsMessageType.audio:
        return TranslationKeys.msgTypeAudio.tr;
      case ContactsMessageType.gift:
        return _giftPreview(message);
      case ContactsMessageType.card:
        return _cardPreview(message);
      case ContactsMessageType.shareRoom:
        return TranslationKeys.msgTypeShareRoom.tr;
      case ContactsMessageType.videoChat:
        final String? desc = message.content?.textContent?.content?.trim();
        return desc?.isNotEmpty == true
            ? desc!
            : TranslationKeys.msgTypeVideoChat.tr;
      case ContactsMessageType.video:
        return TranslationKeys.msgTypeVideo.tr;
      case ContactsMessageType.privateVideo:
        return TranslationKeys.msgTypePrivateVideo.tr;
      case ContactsMessageType.privateImage:
        return TranslationKeys.msgTypePrivateImage.tr;
      case ContactsMessageType.tips:
        final String? tips = message.content?.tipsContent?.tips?.trim();
        return tips ?? '';
    }
  }

  String _giftPreview(ContactsMessageData message) {
    final GiftMessageContentData? gift = message.content?.giftContent;
    final String giftName = gift?.giftNameI18N.showLang ?? '';
    final String label = giftName.isNotEmpty
        ? giftName
        : TranslationKeys.msgTypeGift.tr;
    if (_isPeerSender(message)) {
      return TranslationKeys.giftSentYouGift.trParams(<String, String>{
        'gift': label,
      });
    }
    return TranslationKeys.giftYouSentGift.trParams(<String, String>{
      'gift': label,
    });
  }

  String _cardPreview(ContactsMessageData message) {
    final CardMessageContentData? card = message.content?.cardContent;
    if (card == null) {
      return TranslationKeys.msgTypeCard.tr;
    }
    final String? title = card.title?.trim();
    if (title?.isNotEmpty == true) {
      return title!;
    }
    final String? text = card.text?.trim();
    if (text?.isNotEmpty == true) {
      return text!;
    }
    return TranslationKeys.msgTypeCard.tr;
  }

  bool _isPeerSender(ContactsMessageData message) {
    final int? peerUid = peerUser?.uid;
    final int? senderUid =
        message.senderUid ?? message.sendUser?.uid ?? message.peerUid;
    if (peerUid != null && senderUid != null) {
      return senderUid == peerUid;
    }
    final int? receiverUid = message.receiverUid;
    if (peerUid != null && receiverUid != null) {
      return receiverUid != peerUid;
    }
    // 默认按对方发送处理，避免错误提示“你送出了”。
    return true;
  }
}

// 消息类型 1 文本 | 2 图片 | 3 语音 | 4 礼物 | 5 Tips | 6 卡片 | 7 分享房间 | 8 视频聊天 | 9 视频 | 10 私密视频 | 11 私密图片
enum ContactsMessageType {
  text(1),
  image(2),
  audio(3),
  gift(4),
  tips(5),
  card(6),
  shareRoom(7),
  videoChat(8),
  video(9),
  privateVideo(10),
  privateImage(11);

  final int value;
  const ContactsMessageType(this.value);
  static ContactsMessageType? fromJson(dynamic v) {
    if (v is int) {
      return ContactsMessageType.values.firstWhere(
        (e) => e.value == v,
        orElse: () => ContactsMessageType.text,
      );
    }
    return null;
  }
}

enum IMSendMessageFrom {
  home(1),

  /// 个人主页
  userHome(2),

  /// im聊天列表
  imChatList(3),

  /// 语音房
  voiceRoom(4),

  /// 其它
  other(0),

  /// push
  push(5),

  /// 顶部悬浮窗
  topFloatingWindow(6);

  final int value;
  const IMSendMessageFrom(this.value);
}

class ContactsMessageData {
  final num? contactId;
  final ContactsSendUserData? sendUser;
  final int? senderUid;
  final ContactsMessageContentData? content;
  final ContactsMessageMetaData? meta;
  final bool? showRewardInfo;
  final num? diamondPrice;
  final String? liveId;
  final int? createTime;
  final int? createTimeMs;
  final int? msgId;
  final ContactsMessageType? msgType;
  final int? peerUid;
  final int? receiverUid;
  final int? updateTime;
  final int? updateTimeMs;

  const ContactsMessageData({
    this.contactId,
    this.sendUser,
    this.senderUid,
    this.content,
    this.meta,
    this.showRewardInfo,
    this.diamondPrice,
    this.liveId,
    this.createTime,
    this.createTimeMs,
    this.msgId,
    this.msgType,
    this.peerUid,
    this.receiverUid,
    this.updateTime,
    this.updateTimeMs,
  });

  factory ContactsMessageData.fromJson(Map<String, dynamic> json) =>
      ContactsMessageData(
        contactId: json['contact_id'] as num?,
        sendUser: json['send_user'] == null
            ? null
            : ContactsSendUserData.fromJson(
                json['send_user'] as Map<String, dynamic>,
              ),
        senderUid: json['sender_uid'] as int?,
        content: json['content'] == null
            ? null
            : ContactsMessageContentData.fromJson(
                json['content'] as Map<String, dynamic>,
              ),
        meta: json['meta'] == null
            ? null
            : ContactsMessageMetaData.fromJson(
                json['meta'] as Map<String, dynamic>,
              ),
        showRewardInfo: json['show_reward_info'] as bool?,
        diamondPrice: json['diamond_price'] as num?,
        liveId: json['live_id']?.toString(),
        createTime: json['create_time'] as int?,
        createTimeMs: json['create_time_ms'] as int?,
        msgId: json['msg_id'] as int?,
        msgType: ContactsMessageType.fromJson(json['msg_type']),
        peerUid: json['peer_uid'] as int?,
        receiverUid: json['receiver_uid'] as int?,
        updateTime: json['update_time'] as int?,
        updateTimeMs: json['update_time_ms'] as int?,
      );

  Map<String, dynamic> toJson() => {
    'contact_id': contactId,
    'send_user': sendUser?.toJson(),
    'sender_uid': senderUid,
    'content': content?.toJson(),
    'meta': meta?.toJson(),
    'show_reward_info': showRewardInfo,
    'diamond_price': diamondPrice,
    'live_id': liveId,
    'create_time': createTime,
    'create_time_ms': createTimeMs,
    'msg_id': msgId,
    'msg_type': msgType?.value,
    'peer_uid': peerUid,
    'receiver_uid': receiverUid,
    'update_time': updateTime,
    'update_time_ms': updateTimeMs,
  };
}

class ContactsMessageContentData {
  final TextMessageContentData? textContent;
  final ImageMessageContentData? imageContent;
  final GiftMessageContentData? giftContent;
  final AudioMessageContentData? audioContent;
  final TipsMessageContentData? tipsContent;
  final CardMessageContentData? cardContent;

  const ContactsMessageContentData({
    this.textContent,
    this.imageContent,
    this.giftContent,
    this.audioContent,
    this.tipsContent,
    this.cardContent,
  });

  factory ContactsMessageContentData.fromJson(Map<String, dynamic> json) =>
      ContactsMessageContentData(
        textContent: json['text_content'] == null
            ? null
            : TextMessageContentData.fromJson(
                json['text_content'] as Map<String, dynamic>,
              ),
        imageContent: json['image_content'] == null
            ? null
            : ImageMessageContentData.fromJson(
                json['image_content'] as Map<String, dynamic>,
              ),
        giftContent: json['gift_content'] == null
            ? null
            : GiftMessageContentData.fromJson(
                json['gift_content'] as Map<String, dynamic>,
              ),
        audioContent: json['audio_content'] == null
            ? null
            : AudioMessageContentData.fromJson(
                json['audio_content'] as Map<String, dynamic>,
              ),
        tipsContent: json['tips_content'] == null
            ? null
            : TipsMessageContentData.fromJson(
                json['tips_content'] as Map<String, dynamic>,
              ),
        cardContent: json['card_content'] == null
            ? null
            : CardMessageContentData.fromJson(
                json['card_content'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {
    'text_content': textContent?.toJson(),
    'image_content': imageContent?.toJson(),
    'gift_content': giftContent?.toJson(),
    'audio_content': audioContent?.toJson(),
    'tips_content': tipsContent?.toJson(),
    'card_content': cardContent?.toJson(),
  };
}

class CardMessageContentData {
  final bool? fromOpt;
  final int? imageHeight;
  final int? imageWidth;
  final String? imageUrl;
  final String? title;
  final String? link;
  final String? text;

  const CardMessageContentData({
    this.fromOpt,
    this.imageHeight,
    this.imageWidth,
    this.imageUrl,
    this.title,
    this.link,
    this.text,
  });

  factory CardMessageContentData.fromJson(Map<String, dynamic> json) =>
      CardMessageContentData(
        fromOpt: json['from_opt'] as bool?,
        imageHeight: json['image_height'] as int?,
        imageWidth: json['image_width'] as int?,
        imageUrl: json['image_url']?.toString(),
        title: json['title']?.toString(),
        link: json['link']?.toString(),
        text: json['text']?.toString(),
      );

  Map<String, dynamic> toJson() => {
    'from_opt': fromOpt,
    'image_height': imageHeight,
    'image_width': imageWidth,
    'image_url': imageUrl,
    'title': title,
    'link': link,
    'text': text,
  };
}

class TextMessageContentData {
  final String? content;
  final String? highlightContent;
  final List<TextMessageContentHighlightsData>? highlights;
  final List<String>? leading;

  const TextMessageContentData({
    this.content,
    this.highlightContent,
    this.highlights,
    this.leading,
  });

  factory TextMessageContentData.fromJson(Map<String, dynamic> json) =>
      TextMessageContentData(
        content: json['content']?.toString(),
        highlightContent: json['highlight_content']?.toString(),
        highlights: (json['highlights'] as List?)
            ?.map(
              (e) => TextMessageContentHighlightsData.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
        leading: (json['leading'] as List?)?.map((e) => e.toString()).toList(),
      );

  Map<String, dynamic> toJson() => {
    'content': content,
    'highlight_content': highlightContent,
    'highlights': highlights?.map((e) => e.toJson()).toList(),
    'leading': leading,
  };
}

class ImageMessageContentData {
  final String? url;
  final int? width;
  final int? height;

  const ImageMessageContentData({this.url, this.width, this.height});

  factory ImageMessageContentData.fromJson(Map<String, dynamic> json) =>
      ImageMessageContentData(
        url: json['url']?.toString(),
        width: json['width'] as int?,
        height: json['height'] as int?,
      );

  Map<String, dynamic> toJson() => {
    'url': url,
    'width': width,
    'height': height,
  };
}

class AudioMessageContentData {
  final String? url;
  final int? duration;

  const AudioMessageContentData({this.url, this.duration});

  factory AudioMessageContentData.fromJson(Map<String, dynamic> json) =>
      AudioMessageContentData(
        url: json['url']?.toString(),
        duration: json['duration'] as int?,
      );

  Map<String, dynamic> toJson() => {'url': url, 'duration': duration};
}

class GiftMessageContentData {
  final int? sender;
  final int? receiver;
  final AppI18n? giftNameI18N;
  final String? giftPic;
  final int? giftId;
  final int? num;
  final int? resId;
  final int? giftPrice;
  final int? giftGold;
  final int? giftPoint;
  final String? content;
  final dynamic highlights;

  const GiftMessageContentData({
    this.sender,
    this.receiver,
    this.giftNameI18N,
    this.giftPic,
    this.giftId,
    this.num,
    this.resId,
    this.giftPrice,
    this.giftGold,
    this.giftPoint,
    this.content,
    this.highlights,
  });

  factory GiftMessageContentData.fromJson(Map<String, dynamic> json) =>
      GiftMessageContentData(
        sender: json['sender'] as int?,
        receiver: json['receiver'] as int?,
        giftNameI18N: json['gift_name_i18_n'] == null
            ? null
            : AppI18n.fromJson(json['gift_name_i18_n'] as Map<String, dynamic>),
        giftPic: json['gift_pic']?.toString(),
        giftId: json['gift_id'] as int?,
        num: json['num'] as int?,
        resId: json['res_id'] as int?,
        giftPrice: json['gift_price'] as int?,
        giftGold: json['gift_gold'] as int?,
        giftPoint: json['gift_point'] as int?,
        content: json['content']?.toString(),
        highlights: json['highlights'],
      );

  Map<String, dynamic> toJson() => {
    'sender': sender,
    'receiver': receiver,
    'gift_name_i18_n': giftNameI18N?.toJson(),
    'gift_pic': giftPic,
    'gift_id': giftId,
    'num': num,
    'res_id': resId,
    'gift_price': giftPrice,
    'gift_gold': giftGold,
    'gift_point': giftPoint,
    'content': content,
    'highlights': highlights,
  };
}

class TipsMessageContentData {
  final String? tips;
  final List<TextMessageContentHighlightsData>? highlights;
  const TipsMessageContentData({this.tips, this.highlights});

  factory TipsMessageContentData.fromJson(Map<String, dynamic> json) =>
      TipsMessageContentData(
        tips: json['tips']?.toString(),
        highlights: (json['highlights'] as List?)
            ?.map(
              (e) => TextMessageContentHighlightsData.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'tips': tips,
    'highlights': highlights?.map((e) => e.toJson()).toList(),
  };
}

class HighlightActionParam {
  final String? links;
  final String? textColor;
  const HighlightActionParam({this.links, this.textColor});

  factory HighlightActionParam.fromJson(Map<String, dynamic> json) =>
      HighlightActionParam(
        links: json['links']?.toString(),
        textColor: json['textColor']?.toString(),
      );

  Map<String, dynamic> toJson() => {'links': links, 'textColor': textColor};
}

class HighlightAction {
  final String? name; // 'router' | 'color'
  final HighlightActionParam? param;
  const HighlightAction({this.name, this.param});

  factory HighlightAction.fromJson(Map<String, dynamic> json) =>
      HighlightAction(
        name: json['name']?.toString(),
        param: json['param'] == null
            ? null
            : HighlightActionParam.fromJson(
                json['param'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {'name': name, 'param': param?.toJson()};
}

class TextMessageContentHighlightsData {
  final List<HighlightAction>? actions;
  final List<HighlightAction>? baseActions;
  // 支持二维数组或长度为2的一维数组
  final List<List<int>>? ranges;

  const TextMessageContentHighlightsData({
    this.actions,
    this.baseActions,
    this.ranges,
  });

  factory TextMessageContentHighlightsData.fromJson(Map<String, dynamic> json) {
    List<List<int>>? parseRanges(dynamic v) {
      if (v is List) {
        if (v.isEmpty) return <List<int>>[];
        if (v.isNotEmpty && v.first is List) {
          return v
              .map((e) => (e as List).map((x) => x as int).toList())
              .toList();
        } else {
          final one = v.map((x) => x as int).toList();
          return [one];
        }
      }
      return null;
    }

    return TextMessageContentHighlightsData(
      actions: (json['actions'] as List?)
          ?.map((e) => HighlightAction.fromJson(e as Map<String, dynamic>))
          .toList(),
      baseActions: (json['baseActions'] as List?)
          ?.map((e) => HighlightAction.fromJson(e as Map<String, dynamic>))
          .toList(),
      ranges: parseRanges(json['ranges']),
    );
  }

  Map<String, dynamic> toJson() => {
    'actions': actions?.map((e) => e.toJson()).toList(),
    'baseActions': baseActions?.map((e) => e.toJson()).toList(),
    'ranges': ranges,
  };
}

class ContactsMessageMetaData {
  final int? diamondPrice;
  final bool? showRewardInfo;
  final int? rewardReceiverUid;
  final String? liveId;

  const ContactsMessageMetaData({
    this.diamondPrice,
    this.showRewardInfo,
    this.rewardReceiverUid,
    this.liveId,
  });

  factory ContactsMessageMetaData.fromJson(Map<String, dynamic> json) =>
      ContactsMessageMetaData(
        diamondPrice: json['diamond_price'] as int?,
        showRewardInfo: json['show_reward_info'] as bool?,
        rewardReceiverUid: json['reward_receiver_uid'] as int?,
        liveId: json['live_id']?.toString(),
      );

  Map<String, dynamic> toJson() => {
    'diamond_price': diamondPrice,
    'show_reward_info': showRewardInfo,
    'reward_receiver_uid': rewardReceiverUid,
    'live_id': liveId,
  };
}

class ContactsSendUserData {
  final dynamic headframe; // 结构不确定，保持动态
  final String? portrait;
  final int? uid;
  final String? nick;

  const ContactsSendUserData({
    this.headframe,
    this.portrait,
    this.uid,
    this.nick,
  });

  factory ContactsSendUserData.fromJson(Map<String, dynamic> json) =>
      ContactsSendUserData(
        headframe: json['headframe'],
        portrait: json['portrait']?.toString(),
        uid: json['uid'] as int?,
        nick: json['nick']?.toString(),
      );

  Map<String, dynamic> toJson() => {
    'headframe': headframe,
    'portrait': portrait,
    'uid': uid,
    'nick': nick,
  };
}

class ContactsPeerUserData {
  final int? uid;
  final String? nick;
  final String? portrait;
  final dynamic headframe; // 结构不确定，保持动态

  const ContactsPeerUserData({
    this.uid,
    this.nick,
    this.portrait,
    this.headframe,
  });

  factory ContactsPeerUserData.fromJson(Map<String, dynamic> json) =>
      ContactsPeerUserData(
        uid: json['uid'] as int?,
        nick: json['nick']?.toString(),
        portrait: json['portrait']?.toString(),
        headframe: json['headframe'],
      );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'nick': nick,
    'portrait': portrait,
    'headframe': headframe,
  };
}

/// 媒体类型
enum MediaType {
  video(1),
  audio(2);

  final int value;
  const MediaType(this.value);
  static MediaType? fromJson(dynamic v) {
    if (v is int) {
      return v == 2 ? MediaType.audio : MediaType.video;
    }
    return null;
  }
}

/// 发送来源（与 TS 枚举一致）
enum IMFrom {
  other(0),
  home(1),
  userHome(2),
  imChatList(3),
  voiceRoom(4),
  push(5),
  topFloatingWindow(6);

  final int value;
  const IMFrom(this.value);
  static IMFrom? fromJson(dynamic v) => v is int
      ? IMFrom.values.firstWhere(
          (e) => e.value == v,
          orElse: () => IMFrom.other,
        )
      : null;
}

/// 单聊下发 link_msg.tp
enum ImPeerLinkMsgType {
  msg('msg'),
  msgRead('msg_read');

  final String value;
  const ImPeerLinkMsgType(this.value);
  static ImPeerLinkMsgType? fromJson(dynamic v) => v is String
      ? ImPeerLinkMsgType.values.firstWhere(
          (e) => e.value == v,
          orElse: () => ImPeerLinkMsgType.msg,
        )
      : null;
}

/// 长链下发 link_msg.tp
enum MediaLongLinkMsgType {
  /// 呼叫取消（不管是自己呼叫还是主播呼叫）
  mediaCancel('media.cancel'),

  /// 收到来电/收到呼叫
  mediaCall('media.call'),

  /// 对方应答（挂断/接听）都走这个事件
  mediaAnswer('media.answer'),

  /// 收到挂断
  mediaHungUp('media.hung-up'),

  /// 收到1v1通话时的消息
  msg1v1('msg_1v1'),

  /// 通话连线成功
  mediaConnected('media.connected'),

  /// 收到服务端下发的toast
  mediaToast('media.toast');

  final String value;
  const MediaLongLinkMsgType(this.value);
  static MediaLongLinkMsgType? fromJson(dynamic v) => v is String
      ? MediaLongLinkMsgType.values.firstWhere(
          (e) => e.value == v,
          orElse: () => MediaLongLinkMsgType.mediaToast,
        )
      : null;
}

enum SocketEvent {
  /// 即时消息
  imPeer('im.peer'),

  /// 多媒体消息
  media('media'),

  /// 心愿单礼物消息
  wishlistGift('wishlist_gift'),

  /// 登录
  login('login'),

  /// 收到全局消息
  globalClient('global.client');

  final String value;
  const SocketEvent(this.value);
  static SocketEvent? fromJson(dynamic v) => v is String
      ? SocketEvent.values.firstWhere(
          (e) => e.value == v,
          orElse: () => SocketEvent.imPeer,
        )
      : null;
}

/// 登录相关的 link_msg.tp 枚举
/// - 'login'：登录成功/状态同步
/// - 'black_logout'：黑名单强制登出
/// - 'unregister_logout'：注销强制登出
enum LoginLinkMsgType {
  login('login'),
  blackLogout('black_logout'),
  unregisterLogout('unregister_logout');

  final String value;
  const LoginLinkMsgType(this.value);

  static LoginLinkMsgType? fromJson(dynamic v) => v is String
      ? LoginLinkMsgType.values.firstWhere(
          (e) => e.value == v,
          orElse: () => LoginLinkMsgType.login,
        )
      : null;
}

// Socket 通用消息数据
class SocketMessageBaseData {
  final SocketEvent? ev;
  final String? id;
  final String? c;
  final int? err;

  const SocketMessageBaseData({this.ev, this.id, this.c, this.err});

  factory SocketMessageBaseData.fromJson(Map<String, dynamic> json) =>
      SocketMessageBaseData(
        ev: SocketEvent.fromJson(json['ev']),
        id: json['id']?.toString(),
        c: json['c']?.toString(),
        err: json['err'] as int?,
      );

  Map<String, dynamic> toJson() => {
    'ev': ev?.value,
    'id': id,
    'c': c,
    'err': err,
  };
}

class SocketMessageData<T> {
  final SocketMessageBaseData? b;
  final int? dest;
  final String? liveid;
  final String? messageId;
  final List<T>? ms;
  final String? awData;
  final int? uid;
  final int? userid;

  const SocketMessageData({
    this.b,
    this.dest,
    this.liveid,
    this.messageId,
    this.ms,
    this.awData,
    this.uid,
    this.userid,
  });

  factory SocketMessageData.fromJson(
    Map<String, dynamic> json, {
    T Function(Map<String, dynamic> json)? parseMs,
  }) {
    final rawB = json['b'];
    SocketMessageBaseData? base;
    if (rawB is Map<String, dynamic>) {
      base = SocketMessageBaseData.fromJson(rawB);
    }

    return SocketMessageData(
      b: base,
      dest: json['dest'] as int?,
      liveid: json['liveid']?.toString(),
      messageId: json['messageId']?.toString(),
      ms: _parseMs(json['ms'], parseMs),
      awData: json['awData']?.toString(),
      uid: json['uid'] as int?,
      userid: json['userid'] as int?,
    );
  }

  static List<T>? _parseMs<T>(
    dynamic value,
    T Function(Map<String, dynamic> json)? parse,
  ) {
    if (value == null) return null;

    if (value is List) {
      if (parse != null) {
        return value.whereType<Map<String, dynamic>>().map(parse).toList();
      }
      return value.whereType<T>().toList();
    }

    if (parse != null && value is Map<String, dynamic>) {
      return [parse(value)];
    }

    if (value is T) {
      return [value];
    }

    return null;
  }

  Map<String, dynamic> toJson({
    Map<String, dynamic> Function(T value)? toMsJson,
  }) => {
    'b': b?.toJson(),
    'dest': dest,
    'liveid': liveid,
    'messageId': messageId,
    'ms': ms == null
        ? null
        : toMsJson != null
        ? ms!.map(toMsJson).toList()
        : ms,
    'awData': awData,
    'uid': uid,
    'userid': userid,
  };
}

class SocketImPeerMessageData {
  final int? dest;
  final SocketImPeerLinkMsg? linkMsg;
  final String? liveId;
  final int? priority;

  const SocketImPeerMessageData({
    this.dest,
    this.linkMsg,
    this.liveId,
    this.priority,
  });

  factory SocketImPeerMessageData.fromJson(Map<String, dynamic> json) =>
      SocketImPeerMessageData(
        dest: json['dest'] as int?,
        linkMsg: json['link_msg'] == null
            ? null
            : SocketImPeerLinkMsg.fromJson(
                json['link_msg'] as Map<String, dynamic>,
              ),
        liveId: json['live_id']?.toString(),
        priority: json['priority'] as int?,
      );

  Map<String, dynamic> toJson() => {
    'dest': dest,
    'link_msg': linkMsg?.toJson(),
    'live_id': liveId,
    'priority': priority,
  };
}

class SocketImPeerLinkMsg {
  final bool? accepte;
  final int? closer;
  final num? costUnit;
  final String? liveId;
  final MediaType? mediaType; // 1 视频 2 音频
  final int? receiverUid;
  final int? senderUid;
  final int? toastType;
  final ContactsMessageData? info;
  final ImPeerLinkMsgType? tp; // 'msg' | 'msg_read'

  const SocketImPeerLinkMsg({
    this.accepte,
    this.closer,
    this.costUnit,
    this.liveId,
    this.mediaType,
    this.receiverUid,
    this.senderUid,
    this.toastType,
    this.info,
    this.tp,
  });

  factory SocketImPeerLinkMsg.fromJson(Map<String, dynamic> json) =>
      SocketImPeerLinkMsg(
        accepte: json['accepte'] as bool?,
        closer: json['closer'] as int?,
        costUnit: json['cost_unit'] as num?,
        liveId: json['live_id']?.toString(),
        mediaType: MediaType.fromJson(json['media_type']),
        receiverUid: json['receiver_uid'] as int?,
        senderUid: json['sender_uid'] as int?,
        toastType: json['toast_type'] as int?,
        info: json['info'] == null
            ? null
            : ContactsMessageData.fromJson(
                json['info'] as Map<String, dynamic>,
              ),
        tp: ImPeerLinkMsgType.fromJson(json['tp']),
      );

  Map<String, dynamic> toJson() => {
    'accepte': accepte,
    'closer': closer,
    'cost_unit': costUnit,
    'live_id': liveId,
    'media_type': mediaType?.value,
    'receiver_uid': receiverUid,
    'sender_uid': senderUid,
    'toast_type': toastType,
    'info': info?.toJson(),
    'tp': tp?.value,
  };
}

/// Socket 登录事件消息（ev = login）
/// 与 TS 类型保持一致：
/// {
///   dest?: number,
///   priority?: number,
///   live_id?: string,
///   link_msg?: {
///     tp: 'login' | 'black_logout' | 'unregister_logout',
///     uid?: number,
///     sid?: string,
///     lang_tips?: AppI18n
///   }
/// }
class SocketLoginMessageData {
  final int? dest;
  final int? priority;
  final String? liveId;
  final SocketLoginLinkMsg? linkMsg;

  const SocketLoginMessageData({
    this.dest,
    this.priority,
    this.liveId,
    this.linkMsg,
  });

  factory SocketLoginMessageData.fromJson(Map<String, dynamic> json) =>
      SocketLoginMessageData(
        dest: json['dest'] as int?,
        priority: json['priority'] as int?,
        liveId: json['live_id']?.toString(),
        linkMsg: json['link_msg'] == null
            ? null
            : SocketLoginLinkMsg.fromJson(
                json['link_msg'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {
    'dest': dest,
    'priority': priority,
    'live_id': liveId,
    'link_msg': linkMsg?.toJson(),
  };
}

/// 登录事件的 link_msg
class SocketLoginLinkMsg {
  final LoginLinkMsgType? tp; // 'login' | 'black_logout' | 'unregister_logout'
  final int? uid;
  final String? sid;
  final AppI18n? langTips;

  const SocketLoginLinkMsg({this.tp, this.uid, this.sid, this.langTips});

  factory SocketLoginLinkMsg.fromJson(Map<String, dynamic> json) =>
      SocketLoginLinkMsg(
        tp: LoginLinkMsgType.fromJson(json['tp']),
        uid: json['uid'] as int?,
        sid: json['sid']?.toString(),
        langTips: json['lang_tips'] == null
            ? null
            : AppI18n.fromJson(json['lang_tips'] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
    'tp': tp?.value,
    'uid': uid,
    'sid': sid,
    'lang_tips': langTips?.toJson(),
  };
}

class SocketMediaMessageData {
  final int? dest;
  final int? priority;
  final String? liveId;
  final SocketMediaLongLinkMessageData? linkMsg;
  const SocketMediaMessageData({
    this.dest,
    this.priority,
    this.liveId,
    this.linkMsg,
  });

  factory SocketMediaMessageData.fromJson(Map<String, dynamic> json) =>
      SocketMediaMessageData(
        dest: json['dest'] as int?,
        priority: json['priority'] as int?,
        liveId: json['live_id']?.toString(),
        linkMsg: json['link_msg'] == null
            ? null
            : SocketMediaLongLinkMessageData.fromJson(
                json['link_msg'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {
    'dest': dest,
    'priority': priority,
    'live_id': liveId,
    'link_msg': linkMsg?.toJson(),
  };
}

class SocketMediaLongLinkMessageData {
  final MediaLongLinkMsgType? tp;
  final int? receiverUid;
  final int? senderUid;

  /// 连线id
  final String? liveId;
  final SocketMediaLiveInfo? liveInfo;
  final MediaType? mediaType; // 1:视频, 2:语音
  /// 接收接听/拒绝接听
  final bool? accepted;
  final int? costUnit;
  final int? closer;
  final int? toastType;
  final AppI18n? sysTipsI18n;
  final AppI18n? toastContentI18n;
  final ContactsMessageContentData? content;
  final ContactsSendUserData? sendUser;
  final MediaLongLinkMsgPeerOnlineStatus? peerOnlineStatus;

  const SocketMediaLongLinkMessageData({
    this.tp,
    this.receiverUid,
    this.senderUid,
    this.liveId,
    this.liveInfo,
    this.mediaType,
    this.accepted,
    this.costUnit,
    this.closer,
    this.toastType,
    this.sysTipsI18n,
    this.toastContentI18n,
    this.content,
    this.sendUser,
    this.peerOnlineStatus,
  });

  factory SocketMediaLongLinkMessageData.fromJson(Map<String, dynamic> json) =>
      SocketMediaLongLinkMessageData(
        tp: MediaLongLinkMsgType.fromJson(json['tp']),
        receiverUid: json['receiver_uid'] as int?,
        senderUid: json['sender_uid'] as int?,
        liveId: json['live_id']?.toString(),
        liveInfo: json['live_info'] == null
            ? null
            : SocketMediaLiveInfo.fromJson(
                json['live_info'] as Map<String, dynamic>,
              ),
        mediaType: MediaType.fromJson(json['media_type']),
        accepted: json['accepted'] as bool?,
        costUnit: json['cost_unit'] as int?,
        closer: json['closer'] as int?,
        toastType: json['toast_type'] as int?,
        sysTipsI18n: json['sys_tips_i18n'] == null
            ? null
            : AppI18n.fromJson(json['sys_tips_i18n'] as Map<String, dynamic>),
        toastContentI18n: json['toast_content_i18n'] == null
            ? null
            : AppI18n.fromJson(
                json['toast_content_i18n'] as Map<String, dynamic>,
              ),
        content: json['content'] == null
            ? null
            : ContactsMessageContentData.fromJson(
                json['content'] as Map<String, dynamic>,
              ),
        sendUser: json['send_user'] == null
            ? null
            : ContactsSendUserData.fromJson(
                json['send_user'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {
    'tp': tp?.value,
    'receiver_uid': receiverUid,
    'sender_uid': senderUid,
    'live_id': liveId,
    'live_info': liveInfo?.toJson(),
    'media_type': mediaType?.value,
    'accepted': accepted,
    'cost_unit': costUnit,
    'closer': closer,
    'toast_type': toastType,
    'sys_tips_i18n': sysTipsI18n?.toJson(),
    'toast_content_i18n': toastContentI18n?.toJson(),
    'content': content?.toJson(),
    'send_user': sendUser?.toJson(),
  };
}

class MediaLongLinkMsgPeerOnlineStatus {
  final int? uid;
  final bool? online;
  final bool? call;
  final int? onlineTs;
  const MediaLongLinkMsgPeerOnlineStatus({
    this.uid,
    this.online,
    this.call,
    this.onlineTs,
  });
  factory MediaLongLinkMsgPeerOnlineStatus.fromJson(
    Map<String, dynamic> json,
  ) => MediaLongLinkMsgPeerOnlineStatus(
    uid: json['uid'] as int?,
    online: json['online'] as bool?,
    call: json['call'] as bool?,
    onlineTs: json['online_ts'],
  );

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'online': online,
    'call': call,
    'online_ts': onlineTs,
  };
}

class SocketMediaLiveInfo {
  final String? appName;
  final int? owner;
  final String? roomId;
  final int? roomStatus;
  final List<SocketMediaStreamUser>? stream;
  const SocketMediaLiveInfo({
    this.appName,
    this.owner,
    this.roomId,
    this.roomStatus,
    this.stream,
  });

  factory SocketMediaLiveInfo.fromJson(Map<String, dynamic> json) =>
      SocketMediaLiveInfo(
        appName: json['app_name']?.toString(),
        owner: json['owner'] as int?,
        roomId: json['room_id']?.toString(),
        roomStatus: json['room_status'] as int?,
        stream: (json['stream'] as List?)
            ?.map(
              (e) => SocketMediaStreamUser.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'app_name': appName,
    'owner': owner,
    'room_id': roomId,
    'room_status': roomStatus,
    'stream': stream?.map((e) => e.toJson()).toList(),
  };
}

class SocketMediaStreamUser {
  final String? streamId;
  final int? uid;
  const SocketMediaStreamUser({this.streamId, this.uid});

  factory SocketMediaStreamUser.fromJson(Map<String, dynamic> json) =>
      SocketMediaStreamUser(
        streamId: json['stream_id']?.toString(),
        uid: json['uid'] as int?,
      );

  Map<String, dynamic> toJson() => {'stream_id': streamId, 'uid': uid};
}

class SocketGlobalClientMessageData {
  final int? dest;
  final int? priority;
  final String? liveId;
  final SocketGlobalClientLinkMsg? linkMsg;

  const SocketGlobalClientMessageData({
    this.dest,
    this.priority,
    this.liveId,
    this.linkMsg,
  });

  factory SocketGlobalClientMessageData.fromJson(Map<String, dynamic> json) =>
      SocketGlobalClientMessageData(
        dest: json['dest'] as int?,
        priority: json['priority'] as int?,
        liveId: json['live_id']?.toString(),
        linkMsg: json['link_msg'] == null
            ? null
            : SocketGlobalClientLinkMsg.fromJson(
                json['link_msg'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {
    'dest': dest,
    'priority': priority,
    'live_id': liveId,
    'link_msg': linkMsg?.toJson(),
  };
}

/// 全局客户端消息类型
enum GlobalClientLinkMsgType {
  /// 金币更新
  goldCoinUpdate('gold_coin_update');

  final String value;
  const GlobalClientLinkMsgType(this.value);

  static GlobalClientLinkMsgType? fromJson(dynamic v) => v is String
      ? GlobalClientLinkMsgType.values.firstWhere(
          (e) => e.value == v,
          orElse: () => GlobalClientLinkMsgType.goldCoinUpdate,
        )
      : null;
}

class SocketGlobalClientLinkMsg {
  final GlobalClientLinkMsgType? tp;
  final int? uid;
  const SocketGlobalClientLinkMsg({this.tp, this.uid});

  factory SocketGlobalClientLinkMsg.fromJson(Map<String, dynamic> json) =>
      SocketGlobalClientLinkMsg(
        tp: GlobalClientLinkMsgType.fromJson(json['tp']),
        uid: json['uid'] as int?,
      );

  Map<String, dynamic> toJson() => {'tp': tp?.value, 'uid': uid};
}

class SocketWishlistGiftMessageData {
  final int? dest;
  final int? priority;
  final String? liveId;
  final SocketWishlistGiftLinkMsg? linkMsg;

  const SocketWishlistGiftMessageData({
    this.dest,
    this.priority,
    this.liveId,
    this.linkMsg,
  });

  factory SocketWishlistGiftMessageData.fromJson(Map<String, dynamic> json) =>
      SocketWishlistGiftMessageData(
        dest: json['dest'] as int?,
        priority: json['priority'] as int?,
        liveId: json['live_id']?.toString(),
        linkMsg: json['link_msg'] == null
            ? null
            : SocketWishlistGiftLinkMsg.fromJson(
                json['link_msg'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() => {
    'dest': dest,
    'priority': priority,
    'live_id': liveId,
    'link_msg': linkMsg?.toJson(),
  };
}

/// 心愿单礼物消息类型
enum WishlistGiftLinkMsgType {
  /// 发送心愿单礼物弹窗
  sendWishlistGiftPop('send_wishlist_gift_pop');

  final String value;
  const WishlistGiftLinkMsgType(this.value);

  static WishlistGiftLinkMsgType? fromJson(dynamic v) => v is String
      ? WishlistGiftLinkMsgType.values.firstWhere(
          (e) => e.value == v,
          orElse: () => WishlistGiftLinkMsgType.sendWishlistGiftPop,
        )
      : null;
}

class SocketWishlistGiftLinkMsg {
  final WishlistGiftLinkMsgType? tp;
  final SocketWishlistGiftInfo? giftInfo;
  const SocketWishlistGiftLinkMsg({this.tp, this.giftInfo});

  factory SocketWishlistGiftLinkMsg.fromJson(Map<String, dynamic> json) =>
      SocketWishlistGiftLinkMsg(
        tp: WishlistGiftLinkMsgType.fromJson(json['tp']),
        giftInfo: json['gift_info'] == null
            ? null
            : SocketWishlistGiftInfo.fromJson(
                json['gift_info'] as Map<String, dynamic>,
              ),
      );

  Map<String, dynamic> toJson() =>
      {'tp': tp?.value, 'gift_info': giftInfo?.toJson()};
}

class SocketWishlistGiftInfo {
  final int? busiType;
  final int? giftAttr;
  final String? giftPic;
  final int? giftType;
  final AppI18n? giftName;
  final int? iconId;
  final int? id;
  final num? price;
  final int? resId;
  final int? status;
  final List<dynamic>? vipConf;

  const SocketWishlistGiftInfo({
    this.busiType,
    this.giftAttr,
    this.giftPic,
    this.giftType,
    this.giftName,
    this.iconId,
    this.id,
    this.price,
    this.resId,
    this.status,
    this.vipConf,
  });

  factory SocketWishlistGiftInfo.fromJson(Map<String, dynamic> json) =>
      SocketWishlistGiftInfo(
        busiType: json['busi_type'] as int?,
        giftAttr: json['gift_attr'] as int?,
        giftPic: json['gift_pic']?.toString(),
        giftType: json['gift_type'] as int?,
        giftName: json['i18n_conf'] == null
            ? null
            : AppI18n.fromJson(
                (json['i18n_conf'] as Map<String, dynamic>)['gift_name']
                    as Map<String, dynamic>,
              ),
        iconId: json['icon_id'] as int?,
        id: json['id'] as int?,
        price: json['price'] as num?,
        resId: json['res_id'] as int?,
        status: json['status'] as int?,
        vipConf: (json['vip_conf'] as List?)?.toList(),
      );

  Map<String, dynamic> toJson() => {
    'busi_type': busiType,
    'gift_attr': giftAttr,
    'gift_pic': giftPic,
    'gift_type': giftType,
    'i18n_conf': {if (giftName != null) 'gift_name': giftName!.toJson()},
    'icon_id': iconId,
    'id': id,
    'price': price,
    'res_id': resId,
    'status': status,
    'vip_conf': vipConf,
  };
}
