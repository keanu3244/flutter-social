import 'dart:async';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../core/http/request/im.dart';
import '../../../../core/logger/app_logger.dart';
import '../../../../i18n/index.dart';
import '../../../../services/im_service.dart';
import '../../../../services/user_service.dart';
import '../../../../data/models/im_models.dart' as im;

class MessageTabLogic extends GetxController {
  final ImService _im = ImService.to;

  /// 首次进入时尝试拉取（若已登录且本地为空）
  /// 为防止卡顿，所有异步操作都限制在 10 秒内完成
  Future<void> ensureInit() async {
    try {
      if (Get.find<UserService>().isLoggedIn.value &&
          _im.conversations.isEmpty &&
          !_im.isFetchingConversations.value) {
        try {
          await Future.wait([
            _im.refreshConversations(),
            _im.refreshTotalUnread(),
          ]).timeout(const Duration(seconds: 10));
        } on TimeoutException {
          appLogger.w('MessageTab initialization timeout after 10 seconds');
          // 超时不中断流程，允许页面继续使用
        }
      }
    } catch (e) {
      appLogger.w('MessageTab ensureInit failed: $e');
    }
  }

  Future<void> togglePinConversation(im.ContactsData data) async {
    final int? contactId = data.contactId?.toInt();
    if (contactId == null || contactId <= 0) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      return;
    }
    final bool isPinned = data.contactBusType == 50;
    await _runMutation(() async {
      await ImRequest.topConversation(
        contactId: contactId,
        type: isPinned ? 2 : 1,
      );
    });
  }

  Future<void> deleteConversation(im.ContactsData data) async {
    final num? contactId = data.contactId;
    if (contactId == null) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      return;
    }
    final int? peerId = data.peerUser?.uid;
    await _runMutation(() async {
      // 先远端删除
      await ImRequest.deleteConversation(contactId: contactId, peerId: peerId);
      // 再本地删除，保证 UI 立即更新
      await _im.deleteLocalConversationByRemote(
        remoteContactId: contactId,
        peerUid: peerId,
      );
    });
  }

  Future<void> deleteAllConversations() async {
    await _runMutation(() async {
      await Future.wait([
        ImRequest.deleteAllConversation(),
        ImRequest.clearAllUnreadCount(),
      ]);
      // 清空本地缓存，确保列表即时置空
      await _im.clearLocalConversations();
    });
  }

  Future<void> markAllAsRead() async {
    await _runMutation(() async {
      await _im.clearAllUnread();
    });
  }

  Future<void> _runMutation(Future<void> Function() task) async {
    SmartDialog.showLoading();
    try {
      await task();
      await _refreshAfterMutation();
    } catch (e, s) {
      appLogger.e('Message tab action failed: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      SmartDialog.dismiss();
    }
  }

  Future<void> _refreshAfterMutation() async {
    await Future.wait([_im.refreshConversations(), _im.refreshTotalUnread()]);
  }
}
