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
    186,
    246,
    25,
    220,
    72,
    223,
    67,
    102,
    48,
    145,
    107,
    150,
    154,
    51,
    181,
    212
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

class tAnjLmcWm3W9 extends StatefulWidget {
  const tAnjLmcWm3W9({super.key});

  @override
  State<tAnjLmcWm3W9> createState() => _t1yy8mci3YHbb();
}

class _t1yy8mci3YHbb extends State<tAnjLmcWm3W9> {
  late final String _fwAseZbstA6d;

  @override
  void initState() {
    super.initState();
    _fwAseZbstA6d = UniqueKey().toString();
    final logic = Get.put(tgsmU3BtsgJ(), tag: _fwAseZbstA6d);
    // 尝试初始化会话/未读
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logic.ensureInit();
    });
  }

  @override
  void dispose() {
    Get.delete<tgsmU3BtsgJ>(tag: _fwAseZbstA6d);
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
            title: Text(tfuIwebYMTlw.messageTitle.tr),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: Obx(() {
            final list = tLrLRscOpOq6.to.conversations;
            if (list.isEmpty) {
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  const SizedBox(height: 24),
                  Center(child: Text(tfuIwebYMTlw.noConversations.tr)),
                ],
              );
            }

            return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: list.length,
              itemExtent: 80,
              itemBuilder: (phSAEi6o7yH, pKkQfVbSKMPgb) {
                final l7yKtWbN0iWH = list[pKkQfVbSKMPgb];
                final lJBYnvDV9S8 = l7yKtWbN0iWH.peerUser;
                final lC2Axfbe3Odk = l7yKtWbN0iWH.lastMsg;
                final lQv7CApSwI = l7yKtWbN0iWH.unreadCount ?? 0;
                // 是否显示背景图
                final lGQoNLbcLjy8 =
                    [0, 100].contains(l7yKtWbN0iWH.contactBusType);

                String leOxWWb2tdBg = '';
                if (lC2Axfbe3Odk != null) {
                  switch (lC2Axfbe3Odk.msgType) {
                    case im.ekoemYbVcl3c.evKKhCfFMP07:
                      leOxWWb2tdBg =
                          lC2Axfbe3Odk.content?.textContent?.content ?? '';
                      break;
                    case im.ekoemYbVcl3c.evJhHP0MBJhdb:
                      leOxWWb2tdBg = tfuIwebYMTlw.msgTypeImage.tr;
                      break;
                    case im.ekoemYbVcl3c.evZXEfhaOCWdb:
                      leOxWWb2tdBg = tfuIwebYMTlw.msgTypeAudio.tr;
                      break;
                    case im.ekoemYbVcl3c.evIwqvt2PyB5:
                      leOxWWb2tdBg = tfuIwebYMTlw.msgTypeGift.tr;
                      break;
                    case im.ekoemYbVcl3c.evUul5hbFztk4:
                      leOxWWb2tdBg = lC2Axfbe3Odk.content?.tipsContent?.tips ??
                          tfuIwebYMTlw.msgTypeTips.tr;
                      break;
                    case im.ekoemYbVcl3c.evk0cec4KvvF:
                      leOxWWb2tdBg = lC2Axfbe3Odk.content?.cardContent?.title ??
                          tfuIwebYMTlw.msgTypeCard.tr;
                      break;
                    case im.ekoemYbVcl3c.evyUv8nbpaIQd:
                      leOxWWb2tdBg = tfuIwebYMTlw.msgTypeShareRoom.tr;
                      break;
                    case im.ekoemYbVcl3c.evVBinLb2GWjR:
                      leOxWWb2tdBg = tfuIwebYMTlw.msgTypeVideoChat.tr;
                      break;
                    case im.ekoemYbVcl3c.evSrbt0bZ8PzX:
                      leOxWWb2tdBg = tfuIwebYMTlw.msgTypeVideo.tr;
                      break;
                    case im.ekoemYbVcl3c.evSIqMVbkA62d:
                      leOxWWb2tdBg = tfuIwebYMTlw.msgTypePrivateVideo.tr;
                      break;
                    case im.ekoemYbVcl3c.evTGdnmbJhkZF:
                      leOxWWb2tdBg = tfuIwebYMTlw.msgTypePrivateImage.tr;
                      break;
                    case null:
                      leOxWWb2tdBg = '';
                      break;
                  }
                }

                final lAkFbMwWNPA = lJBYnvDV9S8?.portrait;
                final l2M5qf6Xn5jb = lJBYnvDV9S8?.nick?.isNotEmpty == true
                    ? lJBYnvDV9S8!.nick!
                    : (lJBYnvDV9S8?.uid != null
                        ? tfuIwebYMTlw.userWithId
                            .trParams({'uid': '${lJBYnvDV9S8!.uid}'})
                        : tfuIwebYMTlw.conversation.tr);

                return GestureDetector(
                  onTap: () {
                    // TODO: 跳转聊天页
                  },
                  child: Container(
                    height: 80,
                    // 显示背景图
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      image: lGQoNLbcLjy8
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
                            lAkFbMwWNPA.toString(),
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
                                  l2M5qf6Xn5jb,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: tIXeTWSySql.textColorText9,
                                  ),
                                ),
                                Text(
                                  leOxWWb2tdBg,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: tIXeTWSySql.textColorText7,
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
                                l7yKtWbN0iWH.updateTimeMs!.toSmartDateString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tIXeTWSySql.textColorText5,
                                ),
                              ),
                              lQv7CApSwI > 0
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
                                        lQv7CApSwI > 99
                                            ? _obfStr(<int>[
                                                12,
                                                230,
                                                51,
                                                234,
                                                236,
                                                253,
                                                212,
                                                215,
                                                181,
                                                44,
                                                35,
                                                17
                                              ], <int>[
                                                19,
                                                209,
                                                51
                                              ], <int>[
                                                115,
                                                217,
                                                117,
                                                101,
                                                119,
                                                230,
                                                229,
                                                57,
                                                5,
                                                140,
                                                96,
                                                17,
                                                216,
                                                251,
                                                168,
                                                198
                                              ])
                                            : '$lQv7CApSwI',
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
