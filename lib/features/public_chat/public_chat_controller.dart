import 'dart:async';
import 'dart:collection';

import 'package:get/get.dart';

import '../../core/logger/app_logger.dart';
import '../../data/local/database/translation_cache_local_data_source.dart';
import '../../i18n/translation_service.dart';
import '../../services/app_config_service.dart';
import '../../core/http/request/app.dart';
import 'public_chat_models.dart';
import '../../services/event_bus_service.dart';
import '../../services/events/im_events.dart';
import '../../data/models/im_models.dart' as im;
import '../../services/user_service.dart';

/// 公屏消息控制器：负责管理消息列表、翻译与缓存（内存 + Drift）。
class PublicChatController extends GetxController {
  // 消息列表（供视图订阅）
  final RxList<CallPublicMessage> messages = <CallPublicMessage>[].obs;
  RxList<CallPublicMessage> get messagesRx => messages;

  // 内存 LRU 缓存（lang|text -> translation）
  final LinkedHashMap<String, String> _memCache = LinkedHashMap<String, String>();
  final int _memMaxEntries = 500;

  TranslationCacheLocalDataSource get _ds => Get.find<TranslationCacheLocalDataSource>();

  @override
  void onInit() {
    super.onInit();
    ever<bool>(AppConfigService.to.autoTranslateText, (bool enabled) {
      if (!enabled) return;
      int processed = 0;
      // 对最近消息进行补翻（最多 20 条未译的对方消息）
      for (final CallPublicMessage m in messages.reversed) {
        if (processed >= 20) break;
        if (!m.isMine && (m.translatedText == null || m.translatedText!.isEmpty) && !m.isTranslating) {
          processed++;
          unawaited(translate(m));
        }
      }
    });
  }

  StreamSubscription<ImPeerMessageEvent>? _peerSub;
  StreamSubscription<ImMediaMessageEvent>? _mediaSub;

  /// 启用订阅（由宿主页面调用）。
  void attach() {
    detach();
    // 聊天长链文本（ContactsMessageData.text）
    _peerSub = EventBusService.to.on<ImPeerMessageEvent>().listen((event) {
      for (final im.SocketImPeerMessageData m in event.socketMessages) {
        final im.ContactsMessageData? msg = m.linkMsg?.info;
        if (msg == null) continue;
        if (msg.msgType != im.ContactsMessageType.text) continue;
        final int sender = (msg.senderUid ?? 0).toInt();
        final int myUid = UserService.to.uid ?? 0;
        final String text = msg.content?.textContent?.content?.trim() ?? '';
        if (text.isEmpty) continue;
        addMessage(
          text: text,
          isMine: sender == myUid,
          senderName: msg.sendUser?.nick,
          avatarUrl: msg.sendUser?.portrait,
        );
      }
    });
    // 媒体长链 msg_1v1 文本
    _mediaSub = EventBusService.to.on<ImMediaMessageEvent>().listen((event) {
      for (final im.SocketMediaMessageData m in event.messages) {
        final im.SocketMediaLongLinkMessageData? link = m.linkMsg;
        if (link == null) continue;
        if (link.tp != im.MediaLongLinkMsgType.msg1v1) continue;
        final int sender = (link.senderUid ?? 0).toInt();
        final int myUid = UserService.to.uid ?? 0;
        final String text = link.content?.textContent?.content?.trim() ?? '';
        if (text.isEmpty) continue;
        addMessage(
          text: text,
          isMine: sender == myUid,
          senderName: link.sendUser?.nick,
          avatarUrl: link.sendUser?.portrait,
        );
      }
    });
  }

  /// 取消订阅（宿主销毁时调用）。
  void detach() {
    try {
      _peerSub?.cancel();
    } catch (_) {}
    _peerSub = null;
    try {
      _mediaSub?.cancel();
    } catch (_) {}
    _mediaSub = null;
  }

  // 对外：新增一条公屏消息
  void addMessage({
    required String text,
    required bool isMine,
    String? senderName,
    String? avatarUrl,
  }) {
    final msg = CallPublicMessage(
      id: 'cpm_${DateTime.now().microsecondsSinceEpoch}',
      text: text,
      isMine: isMine,
      senderName: senderName,
      avatarUrl: avatarUrl,
      timestamp: DateTime.now(),
    );
    messages.add(msg);

    // 自动翻译（仅对对方消息）
    if (!isMine && AppConfigService.to.autoTranslateText.value) {
      final String lang = _currentLang();
      final String? mem = _getCached(lang, msg.text);
      if (mem != null && mem.isNotEmpty) {
        msg.translatedText = mem;
        messages.refresh();
      } else {
        unawaited(() async {
          try {
            final String? local = await _ds.getTranslation(lang: lang, text: msg.text);
            if (local != null && local.isNotEmpty) {
              _saveCached(lang, msg.text, local);
              msg.translatedText = local;
              messages.refresh();
            } else {
              await translate(msg);
            }
          } catch (_) {
            await translate(msg);
          }
        }());
      }
    }
  }

  // 对外：手动翻译
  Future<void> translate(CallPublicMessage msg) async {
    if (msg.isTranslating || (msg.translatedText != null && msg.translatedText!.isNotEmpty)) return;
    msg.isTranslating = true;
    messages.refresh();
    try {
      final String lang = _currentLang();
      // 先命中内存
      final String? mem = _getCached(lang, msg.text);
      if (mem != null && mem.isNotEmpty) {
        msg.translatedText = mem;
        return;
      }
      // 再命中本地
      try {
        final String? local = await _ds.getTranslation(lang: lang, text: msg.text);
        if (local != null && local.isNotEmpty) {
          _saveCached(lang, msg.text, local);
          msg.translatedText = local;
          return;
        }
      } catch (_) {}

      // 远端翻译
      final resp = await AppRequest.translate(texts: <String>[msg.text], targetLang: lang);
      if (resp.translates.isNotEmpty) {
        final String t = resp.translates.first.trim();
        if (t.isNotEmpty) {
          msg.translatedText = t;
          _saveCached(lang, msg.text, t);
          try {
            await _ds.putTranslation(lang: lang, text: msg.text, translation: t);
          } catch (_) {}
        }
      }
    } catch (e, s) {
      appLogger.e('[PublicChat] translate failed: $e', e, s);
    } finally {
      msg.isTranslating = false;
      messages.refresh();
    }
  }

  // 工具：语言、缓存
  String _currentLang() => TranslationService.to.currentLanguage.toLowerCase();

  String? _getCached(String lang, String text) {
    final String key = '$lang|$text';
    final String? val = _memCache.remove(key);
    if (val != null) _memCache[key] = val; // 触发 LRU 最近使用
    return val;
  }

  void _saveCached(String lang, String text, String translation) {
    final String key = '$lang|$text';
    _memCache.remove(key);
    _memCache[key] = translation;
    while (_memCache.length > _memMaxEntries) {
      _memCache.remove(_memCache.keys.first);
    }
  }

  @override
  void onClose() {
    detach();
    super.onClose();
  }
}
