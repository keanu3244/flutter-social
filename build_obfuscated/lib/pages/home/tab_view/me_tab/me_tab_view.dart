import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import '../../../../constants/app_colors.dart';
import 'me_tab_logic.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';
import '../../../../services/user_service.dart';
import '../../../../core/logger/app_logger.dart';
import '../../../../i18n/index.dart';
import '../../../../routes/app_routes.dart';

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

class tpyorJbFRdZA extends StatefulWidget {
  const tpyorJbFRdZA({super.key});

  @override
  State<tpyorJbFRdZA> createState() => _tarX0MbyQLKD();
}

class _tarX0MbyQLKD extends State<tpyorJbFRdZA> {
  late final String _fyt5sPvhmJab;

  @override
  void initState() {
    super.initState();
    _fyt5sPvhmJab = UniqueKey().toString();
    Get.put(t9ufG9bUcdZ2(), tag: _fyt5sPvhmJab);
  }

  @override
  void dispose() {
    Get.delete<t9ufG9bUcdZ2>(tag: _fyt5sPvhmJab);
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
        Container(color: tpjps1OZ9Qgb.bgColorBg3),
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
            elevation: 0,
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            systemOverlayStyle: SystemUiOverlayStyle.dark,
          ),
          extendBodyBehindAppBar: true,
          backgroundColor: Colors.transparent,
          body: ListView(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 16,
            ),
            children: [
              const SizedBox(height: 8),
              _tyvB3QOVM4h(),
              const SizedBox(height: 12),
              _tgkKQWbNRgYl(),
              const SizedBox(height: 12),
              _tsNrzfbuPVgl(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}

/// 用户信息卡片（头像/昵称/性别/ID 与右侧箭头）
class _tyvB3QOVM4h extends StatelessWidget {
  const _tyvB3QOVM4h();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final info = tM1PembQ6SFA.to.userInfo;
      final portrait = info?.portrait ?? '';
      final nick = info?.nick ?? tmECPabagQRf.notLoggedIn.tr;
      final uid = info?.uid?.toString() ??
          (tM1PembQ6SFA.to.uid?.toString() ??
              _obfStr(<int>[
                181,
                68,
                73,
                235,
                250,
                92,
                115,
                142,
                216,
                47,
                201,
                3
              ], <int>[
                167
              ], <int>[
                30,
                234,
                52,
                73,
                183,
                42,
                238,
                99,
                148,
                121,
                16,
                107,
                221,
                10,
                172,
                169
              ]));
      final isFemale = info?.gender?.code == 1;
      final avatar = portrait.isNotEmpty
          ? NetworkImage(portrait)
          : Assets.images.emptyIco.provider();

      return GestureDetector(
        onTap: () => _mRalUyicaQ3(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Container(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 16,
              children: [
                ExtendedImage.network(
                  portrait,
                  width: 72,
                  height: 72,
                  fit: BoxFit.cover,
                  cache: true,
                  borderRadius: BorderRadius.circular(36),
                  border: Border.all(color: Colors.white, width: 2),
                  shape: BoxShape.circle,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 4,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        children: [
                          Flexible(
                            child: Text(
                              nick,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: tpjps1OZ9Qgb.textColorText10,
                              ),
                            ),
                          ),
                          Image.asset(
                            isFemale
                                ? Assets.images.femaleIco.path
                                : Assets.images.maleIco.path,
                            width: 18,
                            height: 18,
                            fit: BoxFit.contain,
                            matchTextDirection: true,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            tmECPabagQRf.idLabel.trParams({'uid': uid}),
                            style: TextStyle(
                              fontSize: 12,
                              color: tpjps1OZ9Qgb.textColorText5,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _mw12cjcRBmvM(uid),
                            child: Assets.images.copyIco.image(
                              width: 16,
                              height: 16,
                              fit: BoxFit.contain,
                              matchTextDirection: true,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // 使用 Image.asset 的 matchTextDirection 支持 RTL 自动镜像
                Assets.images.rightArrowIco.image(
                  width: 18,
                  height: 18,
                  fit: BoxFit.contain,
                  matchTextDirection: true,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  void _mw12cjcRBmvM(String pPMjwT1PzaJ) async {
    try {
      await Clipboard.setData(ClipboardData(text: pPMjwT1PzaJ));
      SmartDialog.showToast(
        tmECPabagQRf.copySuccess.trParams({'text': pPMjwT1PzaJ}),
      );
    } catch (e, s) {
      vQN4V4bC0alI.e('复制失败: $e', e, s);
    }
  }

  void _mRalUyicaQ3() {
    // 占位：自中心页面暂未实现
    Get.rawSnackbar(
      message: tmECPabagQRf.profileDeveloping.tr,
      duration: const Duration(seconds: 1),
    );
  }
}

/// 钱包卡片（金币余额）
class _tgkKQWbNRgYl extends StatelessWidget {
  const _tgkKQWbNRgYl();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        width: double.infinity,
        height: 68,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: Assets.images.coinCardBg.provider(),
            fit: BoxFit.contain,
            matchTextDirection: true,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 5,
          children: [
            Text(
              '${tmECPabagQRf.wallet.tr}:',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF8A6600),
                fontWeight: FontWeight.w600,
              ),
            ),
            Obx(
              () => Text(
                tM1PembQ6SFA.to.goldDisplay,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: tpjps1OZ9Qgb.textColorText9,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 功能入口列表（帮助与反馈、设置）
class _tsNrzfbuPVgl extends StatelessWidget {
  const _tsNrzfbuPVgl();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            _mjretEb0IYXy(
              iconPath: Assets.images.helpIco.path,
              title: tmECPabagQRf.helpAndFeedback.tr,
              onTap: () {
                // 进入 H5 容器页（当前为固定 URL）
                Get.toNamed(_obfStr(<int>[
                  61,
                  105,
                  146,
                  198,
                  129,
                  150,
                  255,
                  240,
                  127,
                  139,
                  108,
                  198
                ], <int>[
                  91,
                  57,
                  252,
                  157,
                  213
                ], <int>[
                  95,
                  23,
                  157,
                  158,
                  140,
                  53,
                  142,
                  160,
                  201,
                  118,
                  3,
                  175,
                  102,
                  181,
                  65,
                  7
                ]));
              },
            ),
            _mjretEb0IYXy(
              iconPath: Assets.images.settingIco.path,
              title: tmECPabagQRf.settings.tr,
              onTap: () {
                Get.toNamed(tQay6fbMW8Oib.settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _mjretEb0IYXy({
    required String iconPath,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
        child: Row(
          spacing: 8,
          children: [
            Image.asset(iconPath, width: 24, height: 24, fit: BoxFit.contain),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 14, color: Color(0xFF222222)),
              ),
            ),
            // 使用 Image.asset 的 matchTextDirection 支持 RTL 自动镜像
            Assets.images.rightArrowIco.image(
              width: 18,
              height: 18,
              fit: BoxFit.contain,
              color: tpjps1OZ9Qgb.textColorText5,
              matchTextDirection: true,
            ),
          ],
        ),
      ),
    );
  }
}
