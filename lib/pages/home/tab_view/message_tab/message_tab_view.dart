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
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import 'message_tab_logic.dart';

class MessageTabView extends StatefulWidget {
  const MessageTabView({super.key});

  @override
  State<MessageTabView> createState() => _MessageTabViewState();
}

class _MessageTabViewState extends State<MessageTabView> {
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    final logic = Get.put(MessageTabLogic(), tag: _tag);
    // 尝试初始化会话/未读
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logic.ensureInit();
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
                  Center(child: Text(TranslationKeys.noConversations.tr)),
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
                final last = item.lastMsg;
                final unread = item.unreadCount ?? 0;
                // 是否显示背景图
                final showBg = [50, 100].contains(item.contactBusType);

                String subtitle = '';
                if (last != null) {
                  switch (last.msgType) {
                    case im.ContactsMessageType.text:
                      subtitle = last.content?.textContent?.content ?? '';
                      break;
                    case im.ContactsMessageType.image:
                      subtitle = TranslationKeys.msgTypeImage.tr;
                      break;
                    case im.ContactsMessageType.audio:
                      subtitle = TranslationKeys.msgTypeAudio.tr;
                      break;
                    case im.ContactsMessageType.gift:
                      subtitle = TranslationKeys.msgTypeGift.tr;
                      break;
                    case im.ContactsMessageType.tips:
                      subtitle =
                          last.content?.tipsContent?.tips ??
                          TranslationKeys.msgTypeTips.tr;
                      break;
                    case im.ContactsMessageType.card:
                      subtitle =
                          last.content?.cardContent?.title ??
                          TranslationKeys.msgTypeCard.tr;
                      break;
                    case im.ContactsMessageType.shareRoom:
                      subtitle = TranslationKeys.msgTypeShareRoom.tr;
                      break;
                    case im.ContactsMessageType.videoChat:
                      subtitle = TranslationKeys.msgTypeVideoChat.tr;
                      break;
                    case im.ContactsMessageType.video:
                      subtitle = TranslationKeys.msgTypeVideo.tr;
                      break;
                    case im.ContactsMessageType.privateVideo:
                      subtitle = TranslationKeys.msgTypePrivateVideo.tr;
                      break;
                    case im.ContactsMessageType.privateImage:
                      subtitle = TranslationKeys.msgTypePrivateImage.tr;
                      break;
                    case null:
                      subtitle = '';
                      break;
                  }
                }

                final avatar = peer?.portrait;
                final title = peer?.nick?.isNotEmpty == true
                    ? peer!.nick!
                    : (peer?.uid != null
                          ? TranslationKeys.userWithId.trParams({
                              'uid': '${peer!.uid}',
                            })
                          : TranslationKeys.conversation.tr);

                return GestureDetector(
                  onTap: () {
                    if ((item.contactId ?? 0) <= 0) return;
                    final args = ChatArguments.fromConversation(item);
                    AppRoute.chat.toNamed(arguments: args);
                  },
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
                              spacing: 8.h,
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
                                    color: AppColor.textColorText7.color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // 右侧：时间 + 未读红点
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            spacing: 10.h,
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
                                        minWidth: 20.w,
                                        minHeight: 20.h,
                                      ),
                                      alignment: Alignment.center,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 6.w,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.redAccent,
                                        borderRadius: BorderRadius.circular(
                                          10.r,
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
}
