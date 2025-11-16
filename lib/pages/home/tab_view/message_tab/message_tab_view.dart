import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/utils/date/date_time_extensions.dart';

import '../../../../constants/app_colors.dart';
import '../../../../data/models/im_models.dart' as im;
import '../../../../i18n/index.dart';
import '../../../../routes/app_routes.dart';
import '../../../../services/im_service.dart';
import '../../../chat/chat_arguments.dart';
import '../../../../widgets/global_action_sheet.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import 'message_tab_logic.dart';

class MessageTabView extends StatefulWidget {
  const MessageTabView({super.key});

  @override
  State<MessageTabView> createState() => _MessageTabViewState();
}

class _MessageTabViewState extends State<MessageTabView> {
  late final String _tag;
  late final MessageTabLogic _logic;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    _logic = Get.put(MessageTabLogic(), tag: _tag);
    // 尝试初始化会话/未读
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _logic.ensureInit();
    });
  }

  @override
  void dispose() {
    Get.delete<MessageTabLogic>(tag: _tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 顶部背景图在 HomeView 外层统一处理
    final double screenWidth = MediaQuery.of(context).size.width;
    final double headerHeight = screenWidth * (801 / 1501);
    return Stack(
      children: [
        // 底色（可按需更换）
        Container(color: Colors.white),
        // 顶部背景图（在 Scaffold 外层，位于状态栏下方，覆盖到 AppBar 区域后面）
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SizedBox(
            width: double.infinity,
            height: headerHeight,
            child: Assets.images.headBg.image(
              fit: BoxFit.cover,
              width: double.infinity,
              height: headerHeight,
            ),
          ),
        ),
        // 前景内容
        Scaffold(
          appBar: AppBar(
            centerTitle: false,
            title: Text(TranslationKeys.messageTitle.tr),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: Obx(() {
            final list = ImService.to.conversations;
            if (list.isEmpty) {
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  SizedBox(height: 24.h),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 空状态图片，位于文案上方，与文案间距 16.w
                        Assets.images.emptyIco.image(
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

            return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: list.length,
              itemExtent: 80.w,
              itemBuilder: (context, index) {
                final item = list[index];
                final peer = item.peerUser;
                final unread = item.unreadCount ?? 0;
                // 是否显示背景图
                final showBg = [50, 100].contains(item.contactBusType);

                final String subtitle = item.showTextContent;

                final avatar = peer?.portrait;
                final title = peer?.nick ?? '';

                return GestureDetector(
                  onTap: () {
                    if ((item.contactId ?? 0) <= 0) return;
                    final args = ChatArguments.fromConversation(item);
                    AppRoute.chat.toNamed(arguments: args);
                  },
                  onLongPress: () => _handleLongPress(item),
                  child: Container(
                    height: 80.w,
                    // 显示背景图
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      image: showBg
                          ? DecorationImage(
                              image: Assets.images.conversationListItemBg
                                  .provider(),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 12.w,
                        children: [
                          // 头像
                          ExtendedImage.network(
                            avatar.toString(),
                            width: 58.w,
                            height: 58.w,
                            fit: BoxFit.cover,
                            cache: true,
                            borderRadius: BorderRadius.circular(20.r),
                            shape: BoxShape.circle,
                          ),
                          // 标题 + 副标题
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 8.w,
                              children: [
                                Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.textColorText9.color,
                                  ),
                                ),
                                Text(
                                  subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: unread > 0
                                        ? AppColor.primaryColorPrimary.color
                                        : AppColor.textColorText7.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // 右侧：时间 + 未读红点
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            spacing: 10.w,
                            children: [
                              Text(
                                item.updateTimeMs!.toSmartDateString(),
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: AppColor.textColorText5.color,
                                ),
                              ),
                              unread > 0
                                  ? Container(
                                      constraints: BoxConstraints(
                                        minWidth: 22.w,
                                        minHeight: 22.w,
                                      ),
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 7.w,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.redAccent,
                                        borderRadius: BorderRadius.circular(
                                          11.r,
                                        ),
                                        border: Border.all(
                                          width: 2.w,
                                          color: AppColor.textColorText0.color,
                                        ),
                                      ),
                                      child: Text(
                                        unread > 99 ? '99+' : '$unread',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  Future<void> _handleLongPress(im.ContactsData item) async {
    if ((item.contactId ?? 0) <= 0) return;
    if (item.contactBusType == 100) return;
    final bool isPinned = item.contactBusType == 50;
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
        await _logic.togglePinConversation(item);
        break;
      case 1:
        await _logic.deleteConversation(item);
        break;
      case 2:
        await _logic.deleteAllConversations();
        break;
      case 3:
        await _logic.markAllAsRead();
        break;
      default:
        break;
    }
  }
}
