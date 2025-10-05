import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/core/utils/date/date_time_extensions.dart';
import '../../../../constants/app_colors.dart';
import 'message_tab_logic.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import '../../../../services/im_service.dart';
import '../../../../data/models/im_models.dart' as im;
import '../../../../i18n/index.dart';

import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}

class tUyVH6bTkJZY extends StatefulWidget {
  const tUyVH6bTkJZY({super.key});

  @override
  State<tUyVH6bTkJZY> createState() => _th7lVpcifwsQ();
}

class _th7lVpcifwsQ extends State<tUyVH6bTkJZY> {
  late final String _foBd4BbvCrbB;

  @override
  void initState() {
    super.initState();
    _foBd4BbvCrbB = UniqueKey().toString();
    final logic = Get.put(tbGrUxol9bQ(), tag: _foBd4BbvCrbB);
    // 尝试初始化会话/未读
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logic.ensureInit();
    });
  }

  @override
  void dispose() {
    Get.delete<tbGrUxol9bQ>(tag: _foBd4BbvCrbB);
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
            title: Text(t04d77UscPe.messageTitle.tr),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: Obx(() {
            final list = twkcqicHgzGk.to.conversations;
            if (list.isEmpty) {
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  const SizedBox(height: 24),
                  Center(child: Text(t04d77UscPe.noConversations.tr)),
                ],
              );
            }

            return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: list.length,
              itemExtent: 80,
              itemBuilder: (pGmwuJSj06A, pps80acUJbOp) {
                final l8OGyqc04DTP = list[pps80acUJbOp];
                final lOE1owdKmXA = l8OGyqc04DTP.peerUser;
                final lqu3OV3Krgfb = l8OGyqc04DTP.lastMsg;
                final lH5Hp0BNCw = l8OGyqc04DTP.unreadCount ?? 0;
                // 是否显示背景图
                final lDFnosbEgv7w =
                    [0, 100].contains(l8OGyqc04DTP.contactBusType);

                String ldNh9ob8nDIi = '';
                if (lqu3OV3Krgfb != null) {
                  switch (lqu3OV3Krgfb.msgType) {
                    case im.er5m1ucedQMj.evgqZekbnnsW2:
                      ldNh9ob8nDIi =
                          lqu3OV3Krgfb.content?.textContent?.content ?? '';
                      break;
                    case im.er5m1ucedQMj.ev30aI4Tlr68:
                      ldNh9ob8nDIi = t04d77UscPe.msgTypeImage.tr;
                      break;
                    case im.er5m1ucedQMj.evi2YOM0gHjk:
                      ldNh9ob8nDIi = t04d77UscPe.msgTypeAudio.tr;
                      break;
                    case im.er5m1ucedQMj.ev4cJ71vS4LI:
                      ldNh9ob8nDIi = t04d77UscPe.msgTypeGift.tr;
                      break;
                    case im.er5m1ucedQMj.evb5zKUIlefR:
                      ldNh9ob8nDIi = lqu3OV3Krgfb.content?.tipsContent?.tips ??
                          t04d77UscPe.msgTypeTips.tr;
                      break;
                    case im.er5m1ucedQMj.evYhlzxEYt9K:
                      ldNh9ob8nDIi = lqu3OV3Krgfb.content?.cardContent?.title ??
                          t04d77UscPe.msgTypeCard.tr;
                      break;
                    case im.er5m1ucedQMj.evv085qbK6aIF:
                      ldNh9ob8nDIi = t04d77UscPe.msgTypeShareRoom.tr;
                      break;
                    case im.er5m1ucedQMj.evMyxflb06fzW:
                      ldNh9ob8nDIi = t04d77UscPe.msgTypeVideoChat.tr;
                      break;
                    case im.er5m1ucedQMj.ev2RClCbb6MMy:
                      ldNh9ob8nDIi = t04d77UscPe.msgTypeVideo.tr;
                      break;
                    case im.er5m1ucedQMj.evnfDVNbtV9OX:
                      ldNh9ob8nDIi = t04d77UscPe.msgTypePrivateVideo.tr;
                      break;
                    case im.er5m1ucedQMj.evQL8CXbPTiWU:
                      ldNh9ob8nDIi = t04d77UscPe.msgTypePrivateImage.tr;
                      break;
                    case null:
                      ldNh9ob8nDIi = '';
                      break;
                  }
                }

                final llTurhbsMEEu = lOE1owdKmXA?.portrait;
                final lJJpHNze1vv = lOE1owdKmXA?.nick?.isNotEmpty == true
                    ? lOE1owdKmXA!.nick!
                    : (lOE1owdKmXA?.uid != null
                        ? t04d77UscPe.userWithId
                            .trParams({'uid': '${lOE1owdKmXA!.uid}'})
                        : t04d77UscPe.conversation.tr);

                return GestureDetector(
                  onTap: () {
                    // TODO: 跳转聊天页
                  },
                  child: Container(
                    height: 80,
                    // 显示背景图
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      image: lDFnosbEgv7w
                          ? DecorationImage(
                              image: Assets.images.conversationListItemBg
                                  .provider(),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 12,
                        children: [
                          // 头像
                          ExtendedImage.network(
                            llTurhbsMEEu.toString(),
                            width: 58,
                            height: 58,
                            fit: BoxFit.cover,
                            cache: true,
                            borderRadius: BorderRadius.circular(20),
                            shape: BoxShape.circle,
                          ),
                          // 标题 + 副标题
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 8,
                              children: [
                                Text(
                                  lJJpHNze1vv,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: tLr9G3OziNf.textColorText9,
                                  ),
                                ),
                                Text(
                                  ldNh9ob8nDIi,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: tLr9G3OziNf.textColorText7,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // 右侧：时间 + 未读红点
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            spacing: 10,
                            children: [
                              Text(
                                l8OGyqc04DTP.updateTimeMs!.toSmartDateString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tLr9G3OziNf.textColorText5,
                                ),
                              ),
                              lH5Hp0BNCw > 0
                                  ? Container(
                                      constraints: const BoxConstraints(
                                        minWidth: 20,
                                        minHeight: 20,
                                      ),
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.redAccent,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        lH5Hp0BNCw > 99
                                            ? _obfStr(<int>[
                                                17,
                                                125,
                                                171,
                                                15,
                                                214,
                                                172,
                                                102,
                                                163,
                                                231,
                                                88,
                                                196,
                                                195
                                              ], <int>[
                                                173,
                                                86,
                                                91
                                              ], <int>[
                                                11,
                                                65,
                                                129,
                                                25,
                                                230,
                                                101,
                                                52,
                                                103,
                                                44,
                                                230,
                                                112,
                                                215,
                                                229,
                                                133,
                                                3,
                                                209
                                              ])
                                            : '$lH5Hp0BNCw',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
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
