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

class tpTYoccj46Vk extends StatefulWidget {
  const tpTYoccj46Vk({super.key});

  @override
  State<tpTYoccj46Vk> createState() => _te8OEEbTOiaZ();
}

class _te8OEEbTOiaZ extends State<tpTYoccj46Vk> {
  late final String _fjJ5SP1uySd;

  @override
  void initState() {
    super.initState();
    _fjJ5SP1uySd = UniqueKey().toString();
    Get.put(taW81MbFXVuZ(), tag: _fjJ5SP1uySd);
  }

  @override
  void dispose() {
    Get.delete<taW81MbFXVuZ>(tag: _fjJ5SP1uySd);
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
        Container(color: tz1sjEkoScd.bgColorBg3),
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
              _tgcxBSeVX1p(),
              const SizedBox(height: 12),
              _tFhAITbkOTaR(),
              const SizedBox(height: 12),
              _tG4MVb5erZL(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}

/// 用户信息卡片（头像/昵称/性别/ID 与右侧箭头）
class _tgcxBSeVX1p extends StatelessWidget {
  const _tgcxBSeVX1p();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final info = tL4btwbgMsml.to.userInfo;
      final portrait = info?.portrait ?? '';
      final nick = info?.nick ?? tisVcXJ1jBw.notLoggedIn.tr;
      final uid = info?.uid?.toString() ??
          (tL4btwbgMsml.to.uid?.toString() ??
              _obfStr(<int>[
                176,
                223,
                246,
                202,
                67,
                240,
                27,
                119,
                137,
                45,
                149,
                181
              ], <int>[
                30
              ], <int>[
                92,
                111,
                61,
                47,
                251,
                56,
                164,
                199,
                0,
                51,
                159,
                50,
                160,
                242,
                82,
                159
              ]));
      final isFemale = info?.gender?.code == 1;
      final avatar = portrait.isNotEmpty
          ? NetworkImage(portrait)
          : Assets.images.emptyIco.provider();

      return GestureDetector(
        onTap: () => _majBwbfLO7J(),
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
                                color: tz1sjEkoScd.textColorText10,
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
                            tisVcXJ1jBw.idLabel.trParams({'uid': uid}),
                            style: TextStyle(
                              fontSize: 12,
                              color: tz1sjEkoScd.textColorText5,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _mhNNmvcJlCBb(uid),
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

  void _mhNNmvcJlCBb(String p5fuDriqN56) async {
    try {
      await Clipboard.setData(ClipboardData(text: p5fuDriqN56));
      SmartDialog.showToast(
        tisVcXJ1jBw.copySuccess.trParams({'text': p5fuDriqN56}),
      );
    } catch (e, s) {
      vv2M49bh76Ol.e('复制失败: $e', e, s);
    }
  }

  void _majBwbfLO7J() {
    // 占位：自中心页面暂未实现
    Get.rawSnackbar(
      message: tisVcXJ1jBw.profileDeveloping.tr,
      duration: const Duration(seconds: 1),
    );
  }
}

/// 钱包卡片（金币余额）
class _tFhAITbkOTaR extends StatelessWidget {
  const _tFhAITbkOTaR();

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
              '${tisVcXJ1jBw.wallet.tr}:',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF8A6600),
                fontWeight: FontWeight.w600,
              ),
            ),
            Obx(
              () => Text(
                tL4btwbgMsml.to.goldDisplay,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: tz1sjEkoScd.textColorText9,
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
class _tG4MVb5erZL extends StatelessWidget {
  const _tG4MVb5erZL();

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
            _mr2KzKbzZMfz(
              iconPath: Assets.images.helpIco.path,
              title: tisVcXJ1jBw.helpAndFeedback.tr,
              onTap: () {
                // 进入 H5 容器页（当前为固定 URL）
                Get.toNamed(_obfStr(<int>[
                  251,
                  239,
                  149,
                  184,
                  200,
                  133,
                  102,
                  72,
                  115,
                  242,
                  5,
                  84
                ], <int>[
                  73,
                  131,
                  1,
                  130,
                  242
                ], <int>[
                  40,
                  165,
                  58,
                  60,
                  36,
                  73,
                  41,
                  208,
                  217,
                  251,
                  201,
                  214,
                  215,
                  151,
                  72,
                  18
                ]));
              },
            ),
            _mr2KzKbzZMfz(
              iconPath: Assets.images.settingIco.path,
              title: tisVcXJ1jBw.settings.tr,
              onTap: () {
                Get.toNamed(tVRCK5yxjD0.settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _mr2KzKbzZMfz({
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
              color: tz1sjEkoScd.textColorText5,
              matchTextDirection: true,
            ),
          ],
        ),
      ),
    );
  }
}
