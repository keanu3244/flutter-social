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
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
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

class tG3dYybrMIr7 extends StatefulWidget {
  const tG3dYybrMIr7({super.key});

  @override
  State<tG3dYybrMIr7> createState() => _tpbUQWbQO3tM();
}

class _tpbUQWbQO3tM extends State<tG3dYybrMIr7> {
  late final String _f3NE0ucHmI0r;

  @override
  void initState() {
    super.initState();
    _f3NE0ucHmI0r = UniqueKey().toString();
    final logic = Get.put(tR9qHtPDaQL(), tag: _f3NE0ucHmI0r);
    // 尝试初始化会话/未读
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logic.ensureInit();
    });
  }

  @override
  void dispose() {
    Get.delete<tR9qHtPDaQL>(tag: _f3NE0ucHmI0r);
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
            title: Text(t6OiTSG7jKr.messageTitle.tr),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: Obx(() {
            final list = tDblo4bvGYJib.to.conversations;
            if (list.isEmpty) {
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  const SizedBox(height: 24),
                  Center(child: Text(t6OiTSG7jKr.noConversations.tr)),
                ],
              );
            }

            return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: list.length,
              itemExtent: 80,
              itemBuilder: (pKopzQJsNfM, pHQBrPb0XKee) {
                final lGLKugcab8gD = list[pHQBrPb0XKee];
                final llFP0od5gwE = lGLKugcab8gD.peerUser;
                final lAKan3oQBeR = lGLKugcab8gD.lastMsg;
                final lMLCuj5wnG6 = lGLKugcab8gD.unreadCount ?? 0;
                // 是否显示背景图
                final l2YaUhcmPz60 =
                    [0, 100].contains(lGLKugcab8gD.contactBusType);

                String lTnGjTbG1K7A = '';
                if (lAKan3oQBeR != null) {
                  switch (lAKan3oQBeR.msgType) {
                    case im.emwHeocMLsbk.evuw9uV3MKFc:
                      lTnGjTbG1K7A =
                          lAKan3oQBeR.content?.textContent?.content ?? '';
                      break;
                    case im.emwHeocMLsbk.eveR3gcbPt6y2:
                      lTnGjTbG1K7A = t6OiTSG7jKr.msgTypeImage.tr;
                      break;
                    case im.emwHeocMLsbk.evd1oMbgpEMh:
                      lTnGjTbG1K7A = t6OiTSG7jKr.msgTypeAudio.tr;
                      break;
                    case im.emwHeocMLsbk.evqTCeU692nq:
                      lTnGjTbG1K7A = t6OiTSG7jKr.msgTypeGift.tr;
                      break;
                    case im.emwHeocMLsbk.evvAJsabNyGM4:
                      lTnGjTbG1K7A = lAKan3oQBeR.content?.tipsContent?.tips ??
                          t6OiTSG7jKr.msgTypeTips.tr;
                      break;
                    case im.emwHeocMLsbk.evehj6Lqo2Kj:
                      lTnGjTbG1K7A = lAKan3oQBeR.content?.cardContent?.title ??
                          t6OiTSG7jKr.msgTypeCard.tr;
                      break;
                    case im.emwHeocMLsbk.evYkxKybzDvxc:
                      lTnGjTbG1K7A = t6OiTSG7jKr.msgTypeShareRoom.tr;
                      break;
                    case im.emwHeocMLsbk.evmECdvcUSEh2:
                      lTnGjTbG1K7A = t6OiTSG7jKr.msgTypeVideoChat.tr;
                      break;
                    case im.emwHeocMLsbk.evGRme5bVNMN0:
                      lTnGjTbG1K7A = t6OiTSG7jKr.msgTypeVideo.tr;
                      break;
                    case im.emwHeocMLsbk.evANkhscKHpfM:
                      lTnGjTbG1K7A = t6OiTSG7jKr.msgTypePrivateVideo.tr;
                      break;
                    case im.emwHeocMLsbk.evielSqbC4QB1:
                      lTnGjTbG1K7A = t6OiTSG7jKr.msgTypePrivateImage.tr;
                      break;
                    case null:
                      lTnGjTbG1K7A = '';
                      break;
                  }
                }

                final lIeyekbQ801db = llFP0od5gwE?.portrait;
                final lJcdYwrTXxN = llFP0od5gwE?.nick?.isNotEmpty == true
                    ? llFP0od5gwE!.nick!
                    : (llFP0od5gwE?.uid != null
                        ? t6OiTSG7jKr.userWithId
                            .trParams({'uid': '${llFP0od5gwE!.uid}'})
                        : t6OiTSG7jKr.conversation.tr);

                return GestureDetector(
                  onTap: () {
                    // TODO: 跳转聊天页
                  },
                  child: Container(
                    height: 80,
                    // 显示背景图
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      image: l2YaUhcmPz60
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
                            lIeyekbQ801db.toString(),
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
                                  lJcdYwrTXxN,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: tvk8DE0tZLG.textColorText9,
                                  ),
                                ),
                                Text(
                                  lTnGjTbG1K7A,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: tvk8DE0tZLG.textColorText7,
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
                                lGLKugcab8gD.updateTimeMs!.toSmartDateString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tvk8DE0tZLG.textColorText5,
                                ),
                              ),
                              lMLCuj5wnG6 > 0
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
                                        lMLCuj5wnG6 > 99
                                            ? _obfStr(<int>[
                                                26,
                                                180,
                                                143,
                                                170,
                                                31,
                                                176,
                                                186,
                                                39,
                                                159,
                                                210,
                                                42,
                                                201
                                              ], <int>[
                                                116,
                                                179,
                                                215
                                              ], <int>[
                                                208,
                                                17,
                                                48,
                                                132,
                                                214,
                                                15,
                                                64,
                                                167,
                                                254,
                                                2,
                                                197,
                                                137,
                                                250,
                                                93,
                                                214,
                                                122
                                              ])
                                            : '$lMLCuj5wnG6',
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
