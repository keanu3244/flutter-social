import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:get/get.dart';

import '../../../core/http/request/app.dart';
import '../../../core/logger/app_logger.dart';
import '../../../core/error/app_exceptions.dart';
import '../../../data/models/im_models.dart' as im;
import '../../../data/models/im_local_models.dart';
import '../models/chat_message_bundle.dart';
import '../../../i18n/translation_service.dart';
import '../../../services/app_config_service.dart';
import '../../../services/im_facade.dart';
import '../chat_state.dart';

/// 管理聊天文本翻译的队列、缓存与状态通知。
class ChatTranslationManager {
  ChatTranslationManager({
    required ImFacade imFacade,
    required AppConfigService appConfigService,
    required TranslationService translationService,
    required RxMap<String, MessageTranslationState> states,
    this.onManualFailure,
  }) : _imFacade = imFacade,
       _appConfigService = appConfigService,
       _translationService = translationService,
       _states = states;

  final ImFacade _imFacade;
  final AppConfigService _appConfigService;
  final TranslationService _translationService;
  final VoidCallback? onManualFailure;
  final RxMap<String, MessageTranslationState> _states;

  final Map<String, ChatMessageBundle> _bundles = <String, ChatMessageBundle>{};
  final Set<String> _visibleKeys = <String>{};
  final Set<String> _priorityKeys = <String>{};
  final Set<String> _inFlightKeys = <String>{};
  int _runningBatches = 0;
  bool _scheduling = false;
  int? _selfUid;

  // 参数常量
  static const int _batchSize = 10;
  static const int _maxConcurrency = 2;
  static const int _maxRetries = 2;

  /// 当前自动翻译开关。
  bool get autoTranslateEnabled => _appConfigService.autoTranslateText.value;

  /// 根据 messageKey 读取翻译状态。
  MessageTranslationState? stateFor(String key) => _states[key];

  /// 同步最新的消息集合，并根据配置触发自动翻译。
  void syncMessages({
    required List<ChatMessageBundle> bundles,
    required bool autoTranslateEnabled,
    required int? selfUid,
  }) {
    _selfUid = selfUid;
    _bundles
      ..clear()
      ..addEntries(bundles.map((bundle) => MapEntry(bundle.key, bundle)));
    _states.removeWhere((key, _) => !_bundles.containsKey(key));

    final String targetLang = _resolveTargetLanguage();
    for (final ChatMessageBundle bundle in bundles) {
      _syncCachedState(bundle, targetLang);
    }
    if (autoTranslateEnabled) _schedule();
  }

  /// 主动发起翻译按钮操作。
  Future<void> translateOnDemand(String key) async {
    // 手动翻译：加入优先集合并触发调度
    _priorityKeys.add(key);
    _visibleKeys.add(key);
    _schedule();
  }

  /// 在开启自动翻译时，可手动触发一次批量补翻。
  void triggerAutoTranslate() {
    if (!autoTranslateEnabled) return;
    _schedule();
  }

  /// 清理内部资源。
  void dispose() {
    _visibleKeys.clear();
    _priorityKeys.clear();
    _inFlightKeys.clear();
    _bundles.clear();
  }

  void _syncCachedState(ChatMessageBundle bundle, String targetLang) {
    final String key = bundle.key;
    final String? cached = bundle.local.translationFor(targetLang);
    if (cached != null && cached.isNotEmpty) {
      _states[key] = MessageTranslationState(
        languageCode: targetLang,
        translatedText: cached,
      );
      return;
    }
    final MessageTranslationState? current = _states[key];
    if (current == null || current.languageCode != targetLang) {
      _states[key] = MessageTranslationState(languageCode: targetLang);
    }
  }

  // 可见项上报（屏内优先）
  void markVisible(Iterable<String> keys) {
    _visibleKeys.addAll(keys);
    _schedule();
  }

  // 调度批次（批量+并发）
  void _schedule() {
    if (_scheduling) return;
    _scheduling = true;
    Future<void>(() async {
      try {
        final String lang = _resolveTargetLanguage();
        // 收集候选：优先取优先集合，其次其余可见集合
        final Iterable<String> ordered = _priorityKeys.followedBy(
          _visibleKeys.difference(_priorityKeys),
        );
        final List<ChatMessageBundle> candidates = <ChatMessageBundle>[];
        int skippedCached = 0,
            skippedHasResult = 0,
            skippedLoading = 0,
            skippedSelf = 0,
            skippedNonText = 0,
            skippedMissing = 0;
        for (final String key in ordered) {
          if (_inFlightKeys.contains(key)) continue;
          final ChatMessageBundle? b = _bundles[key];
          if (b == null) {
            skippedMissing++;
            continue;
          }
          // 跳过自己发送/非文本
          final bool isMine =
              b.remote.senderUid != null && b.remote.senderUid == _selfUid;
          if (isMine) {
            skippedSelf++;
            continue;
          }
          if (b.remote.msgType != im.ContactsMessageType.text) {
            skippedNonText++;
            continue;
          }
          // 已有结果/缓存/加载中直接跳过
          final MessageTranslationState? st = _states[key];
          if (st?.hasResult == true) {
            skippedHasResult++;
            continue;
          }
          if (st?.loading == true) {
            skippedLoading++;
            continue;
          }
          if (st?.error == true) {
            // 已经错误标记的，不再反复入队
            continue;
          }
          final String? cached = b.local.translationFor(lang);
          if (cached != null && cached.isNotEmpty) {
            skippedCached++;
            continue;
          }
          candidates.add(b);
        }
        if (candidates.isNotEmpty) {
          appLogger.logger.d(
            '[Translate] schedule candidates=${candidates.length}, '
            'skip: cached=$skippedCached, hasResult=$skippedHasResult, '
            'loading=$skippedLoading, self=$skippedSelf, nonText=$skippedNonText, missing=$skippedMissing',
          );
        }

        int idx = 0;
        while (_runningBatches < _maxConcurrency && idx < candidates.length) {
          final int end = (idx + _batchSize) < candidates.length
              ? (idx + _batchSize)
              : candidates.length;
          final List<ChatMessageBundle> batch = candidates.sublist(idx, end);
          idx = end;
          _runningBatches++;
          for (final ChatMessageBundle b in batch) {
            _inFlightKeys.add(b.key);
            // 设置 loading（仅无结果时）
            final MessageTranslationState? st = _states[b.key];
            if (!(st?.hasResult ?? false)) {
              _states[b.key] = MessageTranslationState(
                languageCode: lang,
                loading: true,
              );
            }
          }
          // 触发异步批次
          unawaited(
            _runBatch(batch, lang).whenComplete(() {
              for (final ChatMessageBundle b in batch) {
                _inFlightKeys.remove(b.key);
                _priorityKeys.remove(b.key);
              }
              _runningBatches--;
              _scheduling = false;
              _schedule();
            }),
          );
        }
      } finally {
        _scheduling = false;
      }
    });
  }

  Future<void> _runBatch(List<ChatMessageBundle> batch, String lang) async {
    appLogger.logger.d('[Translate] runBatch start size=${batch.length} lang=$lang');
    // 提取文本，保持顺序
    final List<String> texts = <String>[];
    final List<ChatMessageBundle> order = <ChatMessageBundle>[];
    final List<String> noTextKeys = <String>[];
    for (final ChatMessageBundle b in batch) {
      final String? text = _extractOriginalText(b);
      if (text == null || text.trim().isEmpty) {
        _states[b.key] = MessageTranslationState(
          languageCode: lang,
          error: true,
        );
        noTextKeys.add(b.key);
        continue;
      }
      texts.add(text);
      order.add(b);
    }
    if (noTextKeys.isNotEmpty) {
      appLogger.logger.d('[Translate] runBatch skip noText=${noTextKeys.length}');
    }
    if (texts.isEmpty) return;
    appLogger.logger.d('[Translate] runBatch texts=${texts.length}/${batch.length}');

    int attempt = 0;
    while (true) {
      try {
        final response = await AppRequest.translate(
          texts: texts,
          targetLang: lang,
        );
        final List<String> results = response.translates;
        appLogger.logger.d('[Translate] runBatch response count=${results.length}');
        // 批量回写（事务），提升批处理吞吐
        final List<({int rowId, String languageCode, String translation})>
        batchWrites =
            <({int rowId, String languageCode, String translation})>[];
        for (int i = 0; i < order.length; i++) {
          final ChatMessageBundle b = order[i];
          final String? t = i < results.length ? results[i] : null;
          if (t == null || t.trim().isEmpty) {
            appLogger.logger.d('[Translate] result empty key=${b.key}');
            _states[b.key] = MessageTranslationState(
              languageCode: lang,
              error: true,
            );
            continue;
          }
          batchWrites.add((
            rowId: b.local.rowId,
            languageCode: lang,
            translation: t.trim(),
          ));
        }
        if (batchWrites.isNotEmpty) {
          final updated = await _imFacade.saveMessageTranslationsBatch(
            batchWrites,
          );
          final Map<int, LocalMessage> updatedMap = {
            for (final m in updated) m.rowId: m,
          };
          for (final w in batchWrites) {
            final updatedMsg = updatedMap[w.rowId];
            final bool dbOk =
                (updatedMsg?.translations[lang]?.isNotEmpty ?? false);
            appLogger.logger.d(
              '[Translate] saved rowId=${w.rowId} lang=$lang ok=$dbOk',
            );
          }
          for (final b in order) {
            final String key = b.key;
            final String? value = updatedMap[b.local.rowId]?.translations[lang];
            if (value != null && value.isNotEmpty) {
              _states[key] = MessageTranslationState(
                languageCode: lang,
                translatedText: value,
              );
            }
          }
        }
        return;
      } catch (error, stack) {
        appLogger.logger.e(
          '批量翻译失败(第${attempt + 1}次): $error',
          error: error,
          stackTrace: stack,
        );
        // 判定是否需要重试：网络异常或 5xx
        final ex = ExceptionHandler.handleError(error);
        final bool retryable =
            (ex is NetworkException) ||
            (ex is ServerException && (ex.statusCode ?? 500) >= 500);
        if (!retryable || attempt >= _maxRetries) {
          for (final ChatMessageBundle b in order) {
            _states[b.key] = MessageTranslationState(
              languageCode: lang,
              error: true,
            );
          }
          return;
        }
        final int delayMs = attempt == 0 ? 500 : 2000;
        attempt++;
        await Future.delayed(Duration(milliseconds: delayMs));
        continue;
      }
    }
  }

  String _resolveTargetLanguage() {
    final String code = _translationService.currentLanguage.toLowerCase();
    const Set<String> supported = <String>{
      'en',
      'zh',
      'ar',
      'fr',
      'de',
      'es',
      'pt',
    };
    return supported.contains(code) ? code : 'en';
  }

  String? _extractOriginalText(ChatMessageBundle bundle) {
    final String? remoteText = bundle.remote.content?.textContent?.content;
    if (remoteText != null && remoteText.trim().isNotEmpty) {
      return remoteText;
    }
    final dynamic rawTextContent = bundle.local.rawPayload['text_content'];
    if (rawTextContent is Map<String, dynamic>) {
      final Object? value = rawTextContent['content'];
      if (value is String && value.trim().isNotEmpty) {
        return value;
      }
    }
    return null;
  }
}

// 旧的串行队列实现已移除。
