import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../constants/app_colors.dart';
import '../../../../../data/models/im_models.dart' as im;
import '../../../../../gen/assets.gen.dart';
import '../../../../../i18n/index.dart';
import '../../../../../routes/app_routes.dart';
import '../../../../../widgets/app_image.dart';
import '../../../../../widgets/global_action_sheet.dart';
import '../../../../chat/chat_arguments.dart';
import 'conversation_list_controller.dart';
import 'conversation_tile.dart';

/// 会话列表组件
///
/// 封装了会话列表的完整展示与业务逻辑，包括：
/// - 空状态显示
/// - 会话列表渲染
/// - 点击跳转聊天页
/// - 内置长按菜单（置顶、删除、标记已读）
class ConversationListView extends StatefulWidget {
  const ConversationListView({super.key});

  @override
  State<ConversationListView> createState() => _ConversationListViewState();
}

class _ConversationListViewState extends State<ConversationListView> {
  late final String _tag;
  late final ConversationListController _controller;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    _controller = Get.put(ConversationListController(), tag: _tag);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.ensureInit();
    });
  }

  @override
  void dispose() {
    Get.delete<ConversationListController>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final list = _controller.conversations;

      if (list.isEmpty) {
        return _buildEmptyState();
      }

      return _buildConversationList(list);
    });
  }

  /// 构建空状态视图
  Widget _buildEmptyState() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        SizedBox(height: 24.h),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppImage.asset(
                name: Assets.images.emptyIco.path,
                width: 120.w,
                height: 120.w,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 16.w),
              Text(
                TranslationKeys.noConversations.tr,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColor.textColorText7.color,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 构建会话列表
  Widget _buildConversationList(List<im.ContactsData> list) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        // 监听滚动状态，用于在线状态刷新的防抖控制
        if (notification is ScrollStartNotification) {
          _controller.setScrolling(true);
        } else if (notification is ScrollEndNotification) {
          _controller.setScrolling(false);
        }
        return false;
      },
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: list.length,
        itemExtent: 80.w,
        itemBuilder: (context, index) {
          final item = list[index];
          return ConversationTile(
            conversation: item,
            controller: _controller,
            onTap: () => _handleItemTap(item),
            onLongPress: () => _handleLongPress(item),
          );
        },
      ),
    );
  }

  /// 处理点击跳转聊天页
  void _handleItemTap(im.ContactsData conversation) {
    final args = ChatArguments.fromConversation(conversation);
    AppRoute.chat.toNamed(arguments: args);
  }

  /// 处理长按菜单
  Future<void> _handleLongPress(im.ContactsData item) async {
    if (!_controller.canShowMenu(item)) return;

    final bool isPinned = _controller.isPinned(item);
    final List<String> menus = <String>[
      isPinned
          ? TranslationKeys.messageMenuUnpin.tr
          : TranslationKeys.messageMenuPin.tr,
      TranslationKeys.messageMenuDelete.tr,
      TranslationKeys.messageMenuDeleteAll.tr,
      TranslationKeys.messageMenuMarkRead.tr,
    ];

    final int? result = await GlobalActionSheet.show(
      context: context,
      items: menus,
    );
    if (result == null) return;

    switch (result) {
      case 0:
        await _controller.togglePinConversation(item);
        break;
      case 1:
        await _controller.deleteConversation(item);
        break;
      case 2:
        await _controller.deleteAllConversations();
        break;
      case 3:
        await _controller.markAllAsRead();
        break;
    }
  }
}
