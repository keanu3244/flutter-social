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
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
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

class trOFTKbJZcXab extends StatefulWidget {
  const trOFTKbJZcXab({super.key});

  @override
  State<trOFTKbJZcXab> createState() => _tBpjmGbapDoY();
}

class _tBpjmGbapDoY extends State<trOFTKbJZcXab> {
  late final String _fg0xT3bZPSkK;

  @override
  void initState() {
    super.initState();
    _fg0xT3bZPSkK = UniqueKey().toString();
    final logic = Get.put(tl1hkVrVhyg(), tag: _fg0xT3bZPSkK);
    // 尝试初始化会话/未读
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logic.ensureInit();
    });
  }

  @override
  void dispose() {
    Get.delete<tl1hkVrVhyg>(tag: _fg0xT3bZPSkK);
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
            title: Text(tmECPabagQRf.messageTitle.tr),
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          backgroundColor: Colors.transparent,
          body: Obx(() {
            final list = tZDbEobVy2Cc.to.conversations;
            if (list.isEmpty) {
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  const SizedBox(height: 24),
                  Center(child: Text(tmECPabagQRf.noConversations.tr)),
                ],
              );
            }

            return ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: list.length,
              itemExtent: 80,
              itemBuilder: (pqJmpAJvpNbb, ppqwD1b6lwpn) {
                final lxDkhvceXPdd = list[ppqwD1b6lwpn];
                final lU40NxJoXvj = lxDkhvceXPdd.peerUser;
                final l6ElVibPYAiP = lxDkhvceXPdd.lastMsg;
                final lqlazO2u9Px = lxDkhvceXPdd.unreadCount ?? 0;
                // 是否显示背景图
                final lUCMLSbxs6CG =
                    [0, 100].contains(lxDkhvceXPdd.contactBusType);

                String lVH2r3bBCq4 = '';
                if (l6ElVibPYAiP != null) {
                  switch (l6ElVibPYAiP.msgType) {
                    case im.ePJrmtbVDVPj.evvPzoybHszR:
                      lVH2r3bBCq4 =
                          l6ElVibPYAiP.content?.textContent?.content ?? '';
                      break;
                    case im.ePJrmtbVDVPj.ev8Z1QbZUTMib:
                      lVH2r3bBCq4 = tmECPabagQRf.msgTypeImage.tr;
                      break;
                    case im.ePJrmtbVDVPj.evNNQTYA2pHjb:
                      lVH2r3bBCq4 = tmECPabagQRf.msgTypeAudio.tr;
                      break;
                    case im.ePJrmtbVDVPj.evRjEnl6J3K9:
                      lVH2r3bBCq4 = tmECPabagQRf.msgTypeGift.tr;
                      break;
                    case im.ePJrmtbVDVPj.evgC9AiyHVKE:
                      lVH2r3bBCq4 = l6ElVibPYAiP.content?.tipsContent?.tips ??
                          tmECPabagQRf.msgTypeTips.tr;
                      break;
                    case im.ePJrmtbVDVPj.evDK6xebJCH5r:
                      lVH2r3bBCq4 = l6ElVibPYAiP.content?.cardContent?.title ??
                          tmECPabagQRf.msgTypeCard.tr;
                      break;
                    case im.ePJrmtbVDVPj.evkQvNCbpOYqs:
                      lVH2r3bBCq4 = tmECPabagQRf.msgTypeShareRoom.tr;
                      break;
                    case im.ePJrmtbVDVPj.evDpvgZbeEYzC:
                      lVH2r3bBCq4 = tmECPabagQRf.msgTypeVideoChat.tr;
                      break;
                    case im.ePJrmtbVDVPj.evW9OZKbhU5bs:
                      lVH2r3bBCq4 = tmECPabagQRf.msgTypeVideo.tr;
                      break;
                    case im.ePJrmtbVDVPj.evu2BFEb2nejd:
                      lVH2r3bBCq4 = tmECPabagQRf.msgTypePrivateVideo.tr;
                      break;
                    case im.ePJrmtbVDVPj.evmixoub34GLT:
                      lVH2r3bBCq4 = tmECPabagQRf.msgTypePrivateImage.tr;
                      break;
                    case null:
                      lVH2r3bBCq4 = '';
                      break;
                  }
                }

                final lDAJGxh9VzX = lU40NxJoXvj?.portrait;
                final lY4ZDcbzyE8i = lU40NxJoXvj?.nick?.isNotEmpty == true
                    ? lU40NxJoXvj!.nick!
                    : (lU40NxJoXvj?.uid != null
                        ? tmECPabagQRf.userWithId
                            .trParams({'uid': '${lU40NxJoXvj!.uid}'})
                        : tmECPabagQRf.conversation.tr);

                return GestureDetector(
                  onTap: () {
                    // TODO: 跳转聊天页
                  },
                  child: Container(
                    height: 80,
                    // 显示背景图
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      image: lUCMLSbxs6CG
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
                            lDAJGxh9VzX.toString(),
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
                                  lY4ZDcbzyE8i,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: tpjps1OZ9Qgb.textColorText9,
                                  ),
                                ),
                                Text(
                                  lVH2r3bBCq4,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: tpjps1OZ9Qgb.textColorText7,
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
                                lxDkhvceXPdd.updateTimeMs!.toSmartDateString(),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: tpjps1OZ9Qgb.textColorText5,
                                ),
                              ),
                              lqlazO2u9Px > 0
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
                                        lqlazO2u9Px > 99
                                            ? _obfStr(<int>[
                                                177,
                                                13,
                                                232,
                                                33,
                                                183,
                                                68,
                                                86,
                                                138,
                                                101,
                                                64,
                                                201,
                                                242
                                              ], <int>[
                                                94,
                                                205,
                                                64
                                              ], <int>[
                                                70,
                                                184,
                                                236,
                                                183,
                                                42,
                                                211,
                                                171,
                                                0,
                                                237,
                                                41,
                                                50,
                                                104,
                                                84,
                                                250,
                                                187,
                                                194
                                              ])
                                            : '$lqlazO2u9Px',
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
