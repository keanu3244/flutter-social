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

class tMQHXYbt0EeY extends StatefulWidget {
  const tMQHXYbt0EeY({super.key});

  @override
  State<tMQHXYbt0EeY> createState() => _tqhj4lboXrvz();
}

class _tqhj4lboXrvz extends State<tMQHXYbt0EeY> {
  late final String _fJNwSX2TlU3;

  @override
  void initState() {
    super.initState();
    _fJNwSX2TlU3 = UniqueKey().toString();
    Get.put(tghQ3SbFfVZY(), tag: _fJNwSX2TlU3);
  }

  @override
  void dispose() {
    Get.delete<tghQ3SbFfVZY>(tag: _fJNwSX2TlU3);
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
        Container(color: tIXeTWSySql.bgColorBg3),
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
              _t1Ar9woD4fb(),
              const SizedBox(height: 12),
              _tf3pFjciuPMI(),
              const SizedBox(height: 12),
              _tutxxELlPO1(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}

/// 用户信息卡片（头像/昵称/性别/ID 与右侧箭头）
class _t1Ar9woD4fb extends StatelessWidget {
  const _t1Ar9woD4fb();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final info = tBx8KGbOZXjG.to.userInfo;
      final portrait = info?.portrait ?? '';
      final nick = info?.nick ?? tfuIwebYMTlw.notLoggedIn.tr;
      final uid = info?.uid?.toString() ??
          (tBx8KGbOZXjG.to.uid?.toString() ??
              _obfStr(<int>[
                117,
                137,
                238,
                231,
                60,
                225,
                208,
                21,
                54,
                74,
                198,
                217
              ], <int>[
                223
              ], <int>[
                249,
                106,
                85,
                58,
                209,
                163,
                91,
                178,
                130,
                171,
                176,
                118,
                111,
                2,
                67,
                216
              ]));
      final isFemale = info?.gender?.code == 1;
      final avatar = portrait.isNotEmpty
          ? NetworkImage(portrait)
          : Assets.images.emptyIco.provider();

      return GestureDetector(
        onTap: () => _mos1TrKNYHX(),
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
                                color: tIXeTWSySql.textColorText10,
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
                            tfuIwebYMTlw.idLabel.trParams({'uid': uid}),
                            style: TextStyle(
                              fontSize: 12,
                              color: tIXeTWSySql.textColorText5,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _mJdWO9bJyBdjb(uid),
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

  void _mJdWO9bJyBdjb(String pYa2Q0oTRam) async {
    try {
      await Clipboard.setData(ClipboardData(text: pYa2Q0oTRam));
      SmartDialog.showToast(
        tfuIwebYMTlw.copySuccess.trParams({'text': pYa2Q0oTRam}),
      );
    } catch (e, s) {
      vqdF1kc30Sokb.e('复制失败: $e', e, s);
    }
  }

  void _mos1TrKNYHX() {
    // 占位：自中心页面暂未实现
    Get.rawSnackbar(
      message: tfuIwebYMTlw.profileDeveloping.tr,
      duration: const Duration(seconds: 1),
    );
  }
}

/// 钱包卡片（金币余额）
class _tf3pFjciuPMI extends StatelessWidget {
  const _tf3pFjciuPMI();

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
              '${tfuIwebYMTlw.wallet.tr}:',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF8A6600),
                fontWeight: FontWeight.w600,
              ),
            ),
            Obx(
              () => Text(
                tBx8KGbOZXjG.to.goldDisplay,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: tIXeTWSySql.textColorText9,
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
class _tutxxELlPO1 extends StatelessWidget {
  const _tutxxELlPO1();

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
            _mpfnR2bt00kh(
              iconPath: Assets.images.helpIco.path,
              title: tfuIwebYMTlw.helpAndFeedback.tr,
              onTap: () {
                // 进入 H5 容器页（当前为固定 URL）
                Get.toNamed(_obfStr(<int>[
                  189,
                  51,
                  215,
                  12,
                  90,
                  205,
                  24,
                  224,
                  39,
                  196,
                  73,
                  6
                ], <int>[
                  175,
                  248,
                  131,
                  42,
                  58
                ], <int>[
                  67,
                  141,
                  89,
                  118,
                  116,
                  87,
                  238,
                  79,
                  51,
                  205,
                  223,
                  187,
                  254,
                  17,
                  208,
                  171
                ]));
              },
            ),
            _mpfnR2bt00kh(
              iconPath: Assets.images.settingIco.path,
              title: tfuIwebYMTlw.settings.tr,
              onTap: () {
                Get.toNamed(t7yBzhbD4Xny.settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _mpfnR2bt00kh({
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
              color: tIXeTWSySql.textColorText5,
              matchTextDirection: true,
            ),
          ],
        ),
      ),
    );
  }
}
