import 'dart:collection';

import 'package:flutter/foundation.dart';

import 'package:get/get.dart';

import '../../../core/http/request/app.dart';
import '../../../core/logger/app_logger.dart';
import '../../../data/models/im_local_models.dart';
import '../../../data/models/im_models.dart' as im;
import '../../../i18n/translation_service.dart';
import '../../../services/app_config_service.dart';
import '../../../services/im_facade.dart';
import '../chat_state.dart';

/// 聚合单条消息的本地/远端数据，便于翻译模块处理。
class ChatMessageBundle {
  const ChatMessageBundle({
    required this.key,
    required this.local,
    required this.remote,
  });

  /// 消息唯一 key（由 ChatLogic 构造）。
  final String key;

  /// 对应的本地消息实体，包含缓存翻译等信息。
  final LocalMessage local;

  /// UI 展示所需的远端消息结构。
  final im.ContactsMessageData remote;
}

/// 管理聊天文本翻译的队列、缓存与状态通知。
class ChatTranslationManager {
  ChatTranslationManager({
    required ImFacade imFacade,
    required AppConfigService appConfigService,
    required TranslationService translationService,
    this.onManualFailure,
  }) : _imFacade = imFacade,
       _appConfigService = appConfigService,
       _translationService = translationService;

  final ImFacade _imFacade;
  final AppConfigService _appConfigService;
  final TranslationService _translationService;
  final VoidCallback? onManualFailure;

  final RxMap<String, MessageTranslationState> _states =
      <String, MessageTranslationState>{}.obs;
  RxMap<String, MessageTranslationState> get states => _states;

  final Map<String, ChatMessageBundle> _bundles = <String, ChatMessageBundle>{};
  final ListQueue<_TranslationJob> _queue = ListQueue<_TranslationJob>();
  final Set<String> _runningKeys = <String>{};
  bool _workerRunning = false;
  int? _selfUid;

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
    if (autoTranslateEnabled) {
      _enqueueAutoTranslations(targetLang);
    }
  }

  /// 主动发起翻译按钮操作。
  Future<void> translateOnDemand(String key) async {
    final ChatMessageBundle? bundle = _bundles[key];
    if (bundle == null) return;
    final String targetLang = _resolveTargetLanguage();
    _enqueueJob(
      _TranslationJob(bundle: bundle, targetLanguage: targetLang, manual: true),
    );
  }

  /// 在开启自动翻译时，可手动触发一次批量补翻。
  void triggerAutoTranslate() {
    if (!autoTranslateEnabled) return;
    _enqueueAutoTranslations(_resolveTargetLanguage());
  }

  /// 清理内部资源。
  void dispose() {
    _queue.clear();
    _runningKeys.clear();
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

  void _enqueueAutoTranslations(String targetLang) {
    for (final ChatMessageBundle bundle in _bundles.values) {
      final bool isMine =
          bundle.remote.senderUid != null &&
          bundle.remote.senderUid == _selfUid;
      if (isMine) continue;
      if (bundle.remote.msgType != im.ContactsMessageType.text) continue;
      final MessageTranslationState? state = _states[bundle.key];
      if (state?.hasResult ?? false) continue;
      if (state?.loading ?? false) continue;
      final String? cached = bundle.local.translationFor(targetLang);
      if (cached != null && cached.isNotEmpty) continue;
      _enqueueJob(
        _TranslationJob(
          bundle: bundle,
          targetLanguage: targetLang,
          manual: false,
        ),
      );
    }
  }

  void _enqueueJob(_TranslationJob job) {
    final String jobKey = _taskKey(job.bundle.key, job.targetLanguage);
    if (_runningKeys.contains(jobKey)) return;
    final bool queued = _queue.any(
      (element) =>
          element.bundle.key == job.bundle.key &&
          element.targetLanguage == job.targetLanguage,
    );
    if (queued) {
      if (!job.manual) return;
      _queue.removeWhere(
        (element) =>
            element.bundle.key == job.bundle.key &&
            element.targetLanguage == job.targetLanguage,
      );
    }
    if (job.manual) {
      _queue.addFirst(job);
    } else {
      _queue.add(job);
    }
    _runWorker();
  }

  void _runWorker() {
    if (_workerRunning) return;
    _workerRunning = true;
    Future<void>(() async {
      while (_queue.isNotEmpty) {
        final _TranslationJob job = _queue.removeFirst();
        final String jobKey = _taskKey(job.bundle.key, job.targetLanguage);
        if (_runningKeys.contains(jobKey)) {
          continue;
        }
        _runningKeys.add(jobKey);
        await _performJob(job);
        _runningKeys.remove(jobKey);
      }
      _workerRunning = false;
    });
  }

  Future<void> _performJob(_TranslationJob job) async {
    final ChatMessageBundle bundle = job.bundle;
    final String key = bundle.key;
    final String? text = _extractOriginalText(bundle);
    if (text == null || text.trim().isEmpty) {
      _states[key] = MessageTranslationState(
        languageCode: job.targetLanguage,
        error: true,
      );
      if (job.manual) {
        onManualFailure?.call();
      }
      return;
    }
    _states[key] = MessageTranslationState(
      languageCode: job.targetLanguage,
      loading: true,
    );
    try {
      final response = await AppRequest.translate(
        texts: <String>[text],
        targetLang: job.targetLanguage,
        msgId: bundle.local.msgId?.toString(),
      );
      final String? translated = response.translates.isNotEmpty
          ? response.translates.first
          : null;
      if (translated == null || translated.trim().isEmpty) {
        throw StateError('empty translation');
      }
      await _imFacade.saveMessageTranslation(
        rowId: bundle.local.rowId,
        languageCode: job.targetLanguage,
        translation: translated,
      );
      _states[key] = MessageTranslationState(
        languageCode: job.targetLanguage,
        translatedText: translated.trim(),
      );
    } catch (error, stack) {
      appLogger.e('翻译消息失败: $error', error, stack);
      _states[key] = MessageTranslationState(
        languageCode: job.targetLanguage,
        error: true,
      );
      if (job.manual) {
        onManualFailure?.call();
      }
    }
  }

  String _taskKey(String key, String lang) => '$key|$lang';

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

class _TranslationJob {
  const _TranslationJob({
    required this.bundle,
    required this.targetLanguage,
    required this.manual,
  });

  final ChatMessageBundle bundle;
  final String targetLanguage;
  final bool manual;
}
