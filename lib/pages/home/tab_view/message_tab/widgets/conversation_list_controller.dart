import 'dart:async';

import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../../../core/http/request/im.dart';
import '../../../../../core/logger/app_logger.dart';
import '../../../../../data/models/im_models.dart' as im;
import '../../../../../i18n/index.dart';
import '../../../../../services/im_service.dart';
import '../../../../../services/user_service.dart';

/// 会话列表控制器
///
/// 封装会话列表的完整业务逻辑，包括：
/// - 初始化加载会话
/// - 置顶/取消置顶
/// - 删除单个/全部会话
/// - 标记已读
class ConversationListController extends GetxController {
  final ImService _im = ImService.to;

  /// 会话列表（响应式）
  RxList<im.ContactsData> get conversations => _im.conversations;

  /// 是否正在加载
  RxBool get isLoading => _im.isFetchingConversations;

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
          appLogger.w('ConversationList initialization timeout after 10 seconds');
        }
      }
    } catch (e) {
      appLogger.w('ConversationList ensureInit failed: $e');
    }
  }

  /// 刷新会话列表
  Future<void> refreshList() async {
    await Future.wait([
      _im.refreshConversations(),
      _im.refreshTotalUnread(),
    ]);
  }

  /// 置顶/取消置顶会话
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

  /// 删除单个会话
  Future<void> deleteConversation(im.ContactsData data) async {
    final num? contactId = data.contactId;
    if (contactId == null) {
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
      return;
    }
    final int? peerId = data.peerUser?.uid;
    await _runMutation(() async {
      await ImRequest.deleteConversation(contactId: contactId, peerId: peerId);
      await _im.deleteLocalConversationByRemote(
        remoteContactId: contactId,
        peerUid: peerId,
      );
    });
  }

  /// 删除全部会话
  Future<void> deleteAllConversations() async {
    await _runMutation(() async {
      await Future.wait([
        ImRequest.deleteAllConversation(),
        ImRequest.clearAllUnreadCount(),
      ]);
      await _im.clearLocalConversations();
    });
  }

  /// 标记全部已读
  Future<void> markAllAsRead() async {
    await _runMutation(() async {
      await _im.clearAllUnread();
    });
  }

  /// 检查会话是否可操作（长按菜单）
  bool canShowMenu(im.ContactsData item) {
    if ((item.contactId ?? 0) <= 0) return false;
    if (item.contactBusType == 100) return false;
    return true;
  }

  /// 检查会话是否已置顶
  bool isPinned(im.ContactsData item) {
    return item.contactBusType == 50;
  }

  /// 执行变更操作的通用包装
  Future<void> _runMutation(Future<void> Function() task) async {
    SmartDialog.showLoading();
    try {
      await task();
      await refreshList();
    } catch (e, s) {
      appLogger.e('Conversation action failed: $e', e, s);
      SmartDialog.showToast(TranslationKeys.requestFailed.tr);
    } finally {
      SmartDialog.dismiss();
    }
  }
}
