import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'message_tab_logic.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import '../../../../services/im_service.dart';
import '../../../../data/models/im_models.dart' as im;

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
            title: Obx(() {
              final unread = ImService.to.totalUnread.value;
              return Row(
                children: [
                  const Text('Message'),
                  const SizedBox(width: 8),
                  if (unread > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(10)),
                      child: Text(
                        unread > 99 ? '99+' : '$unread',
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ),
                ],
              );
            }),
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
                children: const [
                  SizedBox(height: 24),
                  Center(child: Text('暂无会话')),
                ],
              );
            }

            return ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: list.length,
              separatorBuilder: (_, __) => const Divider(height: 1, indent: 72),
              itemBuilder: (context, index) {
                final item = list[index];
                final peer = item.peerUser;
                final last = item.lastMsg;
                final unread = item.unreadCount ?? 0;

                String subtitle = '';
                if (last != null) {
                  switch (last.msgType) {
                    case im.ContactsMessageType.text:
                      subtitle = last.content?.textContent?.content ?? '';
                      break;
                    case im.ContactsMessageType.image:
                      subtitle = '[图片]';
                      break;
                    case im.ContactsMessageType.audio:
                      subtitle = '[语音]';
                      break;
                    case im.ContactsMessageType.gift:
                      subtitle = '[礼物]';
                      break;
                    case im.ContactsMessageType.tips:
                      subtitle = last.content?.tipsContent?.tips ?? '[提示]';
                      break;
                    case im.ContactsMessageType.card:
                      subtitle = last.content?.cardContent?.title ?? '[卡片]';
                      break;
                    case im.ContactsMessageType.shareRoom:
                      subtitle = '[房间分享]';
                      break;
                    case im.ContactsMessageType.videoChat:
                      subtitle = '[视频聊天]';
                      break;
                    case im.ContactsMessageType.video:
                      subtitle = '[视频]';
                      break;
                    case im.ContactsMessageType.privateVideo:
                      subtitle = '[私密视频]';
                      break;
                    case im.ContactsMessageType.privateImage:
                      subtitle = '[私密图片]';
                      break;
                    case null:
                      subtitle = '';
                      break;
                  }
                }

                final avatar = peer?.portrait;
                final title = peer?.nick?.isNotEmpty == true
                    ? peer!.nick!
                    : (peer?.uid != null ? '用户${peer!.uid}' : '会话');

                return ListTile(
                  leading: CircleAvatar(
                    radius: 22,
                    backgroundImage: (avatar != null && avatar.isNotEmpty)
                        ? NetworkImage(avatar)
                        : null,
                    child: (avatar == null || avatar.isEmpty)
                        ? const Icon(Icons.person, color: Colors.white)
                        : null,
                  ),
                  title: Row(
                    children: [
                      Expanded(child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis)),
                      if (item.isOfficial == true)
                        Padding(
                          padding: const EdgeInsets.only(left: 6),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: Colors.orangeAccent, borderRadius: BorderRadius.circular(8)),
                            child: const Text('官方', style: TextStyle(color: Colors.white, fontSize: 10)),
                          ),
                        ),
                    ],
                  ),
                  subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                  trailing: unread > 0
                      ? Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(10)),
                          child: Text(
                            unread > 99 ? '99+' : '$unread',
                            style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                        )
                      : const SizedBox.shrink(),
                  onTap: () {
                    // TODO: 跳转聊天页
                  },
                );
              },
            );
          }),
        ),
      ],
    );
  }
}
