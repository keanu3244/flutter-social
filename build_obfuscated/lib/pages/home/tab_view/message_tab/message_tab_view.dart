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
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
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

class teStO1bGfm8n extends StatefulWidget {
  const teStO1bGfm8n({super.key});

  @override
  State<teStO1bGfm8n> createState() => _tyB441b3XpUjb();
}

class _tyB441b3XpUjb extends State<teStO1bGfm8n> {
  late final String _fjnq4vbeVCVt;

  @override
  void initState() {
    super.initState();
    _fjnq4vbeVCVt = UniqueKey().toString();
    final logic = Get.put(tYNtdLZDCIj(), tag: _fjnq4vbeVCVt);
    // 尝试初始化会话/未读
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logic.ensureInit();
    });
  }

  @override
  void dispose() {
    Get.delete<tYNtdLZDCIj>(tag: _fjnq4vbeVCVt);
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
            title: Text(tisVcXJ1jBw.messageTitle.tr),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: Obx(() {
            final list = tW7wmzbIf5vu.to.conversations;
            if (list.isEmpty) {
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  const SizedBox(height: 24),
                  Center(child: Text(tisVcXJ1jBw.noConversations.tr)),
                ],
              );
            }

            return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: list.length,
              itemExtent: 80,
              itemBuilder: (ppX24gF2Cx0, pB1N69bSmeoC) {
                final lYtOPMbUEZnh = list[pB1N69bSmeoC];
                final l0WHRRQxxpcb = lYtOPMbUEZnh.peerUser;
                final lhMpaojqG5R = lYtOPMbUEZnh.lastMsg;
                final lf12g8jbbms = lYtOPMbUEZnh.unreadCount ?? 0;
                // 是否显示背景图
                final lFPwyJbtvV6ib =
                    [0, 100].contains(lYtOPMbUEZnh.contactBusType);

                String l8J6aPbHACAT = '';
                if (lhMpaojqG5R != null) {
                  switch (lhMpaojqG5R.msgType) {
                    case im.eHVOmobNktJb.evL8aiBUok4P:
                      l8J6aPbHACAT =
                          lhMpaojqG5R.content?.textContent?.content ?? '';
                      break;
                    case im.eHVOmobNktJb.ev2htaSnPrWz:
                      l8J6aPbHACAT = tisVcXJ1jBw.msgTypeImage.tr;
                      break;
                    case im.eHVOmobNktJb.ev25P5RbKBTp:
                      l8J6aPbHACAT = tisVcXJ1jBw.msgTypeAudio.tr;
                      break;
                    case im.eHVOmobNktJb.evlxGk1vcrmx:
                      l8J6aPbHACAT = tisVcXJ1jBw.msgTypeGift.tr;
                      break;
                    case im.eHVOmobNktJb.ev5OQMkbwpADx:
                      l8J6aPbHACAT = lhMpaojqG5R.content?.tipsContent?.tips ??
                          tisVcXJ1jBw.msgTypeTips.tr;
                      break;
                    case im.eHVOmobNktJb.evmvUB9YheWb:
                      l8J6aPbHACAT = lhMpaojqG5R.content?.cardContent?.title ??
                          tisVcXJ1jBw.msgTypeCard.tr;
                      break;
                    case im.eHVOmobNktJb.evGAMgdc40cjh:
                      l8J6aPbHACAT = tisVcXJ1jBw.msgTypeShareRoom.tr;
                      break;
                    case im.eHVOmobNktJb.evAJeTYbnjm51:
                      l8J6aPbHACAT = tisVcXJ1jBw.msgTypeVideoChat.tr;
                      break;
                    case im.eHVOmobNktJb.evw14F6bBUWJL:
                      l8J6aPbHACAT = tisVcXJ1jBw.msgTypeVideo.tr;
                      break;
                    case im.eHVOmobNktJb.evcUEchcMcBL:
                      l8J6aPbHACAT = tisVcXJ1jBw.msgTypePrivateVideo.tr;
                      break;
                    case im.eHVOmobNktJb.ev7D6ROb7qZSI:
                      l8J6aPbHACAT = tisVcXJ1jBw.msgTypePrivateImage.tr;
                      break;
                    case null:
                      l8J6aPbHACAT = '';
                      break;
                  }
                }

                final lme98sYUr1K = l0WHRRQxxpcb?.portrait;
                final lR5mjjHTcsr = l0WHRRQxxpcb?.nick?.isNotEmpty == true
                    ? l0WHRRQxxpcb!.nick!
                    : (l0WHRRQxxpcb?.uid != null
                        ? tisVcXJ1jBw.userWithId
                            .trParams({'uid': '${l0WHRRQxxpcb!.uid}'})
                        : tisVcXJ1jBw.conversation.tr);

                return GestureDetector(
                  onTap: () {
                    // TODO: 跳转聊天页
                  },
                  child: Container(
                    height: 80,
                    // 显示背景图
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      image: lFPwyJbtvV6ib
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
                            lme98sYUr1K.toString(),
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
                                  lR5mjjHTcsr,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: tz1sjEkoScd.textColorText9,
                                  ),
                                ),
                                Text(
                                  l8J6aPbHACAT,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: tz1sjEkoScd.textColorText7,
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
                                lYtOPMbUEZnh.updateTimeMs!.toSmartDateString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tz1sjEkoScd.textColorText5,
                                ),
                              ),
                              lf12g8jbbms > 0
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
                                        lf12g8jbbms > 99
                                            ? _obfStr(<int>[
                                                95,
                                                136,
                                                244,
                                                45,
                                                62,
                                                56,
                                                47,
                                                219,
                                                197,
                                                158,
                                                22,
                                                46
                                              ], <int>[
                                                223,
                                                222,
                                                242
                                              ], <int>[
                                                205,
                                                105,
                                                212,
                                                143,
                                                87,
                                                69,
                                                44,
                                                244,
                                                23,
                                                254,
                                                63,
                                                168,
                                                102,
                                                181,
                                                29,
                                                66
                                              ])
                                            : '$lf12g8jbbms',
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
