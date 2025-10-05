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

class truUkpbiczc3 extends StatefulWidget {
  const truUkpbiczc3({super.key});

  @override
  State<truUkpbiczc3> createState() => _t3bqiucVdgBV();
}

class _t3bqiucVdgBV extends State<truUkpbiczc3> {
  late final String _f3gNnwUB2zfb;

  @override
  void initState() {
    super.initState();
    _f3gNnwUB2zfb = UniqueKey().toString();
    Get.put(tvfiXKbhOuCD(), tag: _f3gNnwUB2zfb);
  }

  @override
  void dispose() {
    Get.delete<tvfiXKbhOuCD>(tag: _f3gNnwUB2zfb);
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
        Container(color: tvk8DE0tZLG.bgColorBg3),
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
              _tNvZAEPkEXm(),
              const SizedBox(height: 12),
              _twuiQdcIbci7(),
              const SizedBox(height: 12),
              _tcBpolSPSkV(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}

/// 用户信息卡片（头像/昵称/性别/ID 与右侧箭头）
class _tNvZAEPkEXm extends StatelessWidget {
  const _tNvZAEPkEXm();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final info = tbut8icXHKmL.to.userInfo;
      final portrait = info?.portrait ?? '';
      final nick = info?.nick ?? t6OiTSG7jKr.notLoggedIn.tr;
      final uid = info?.uid?.toString() ??
          (tbut8icXHKmL.to.uid?.toString() ??
              _obfStr(<int>[
                68,
                200,
                128,
                64,
                59,
                200,
                172,
                8,
                56,
                71,
                232,
                201
              ], <int>[
                65
              ], <int>[
                5,
                74,
                18,
                123,
                239,
                13,
                60,
                47,
                141,
                37,
                146,
                210,
                235,
                6,
                53,
                138
              ]));
      final isFemale = info?.gender?.code == 1;
      final avatar = portrait.isNotEmpty
          ? NetworkImage(portrait)
          : Assets.images.emptyIco.provider();

      return GestureDetector(
        onTap: () => _mPdwNGNP99z(),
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
                                color: tvk8DE0tZLG.textColorText10,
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
                            t6OiTSG7jKr.idLabel.trParams({'uid': uid}),
                            style: TextStyle(
                              fontSize: 12,
                              color: tvk8DE0tZLG.textColorText5,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _merveobgOtPib(uid),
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

  void _merveobgOtPib(String piisSgbuR2aP) async {
    try {
      await Clipboard.setData(ClipboardData(text: piisSgbuR2aP));
      SmartDialog.showToast(
        t6OiTSG7jKr.copySuccess.trParams({'text': piisSgbuR2aP}),
      );
    } catch (e, s) {
      vnjXehcyxKuH.e('复制失败: $e', e, s);
    }
  }

  void _mPdwNGNP99z() {
    // 占位：自中心页面暂未实现
    Get.rawSnackbar(
      message: t6OiTSG7jKr.profileDeveloping.tr,
      duration: const Duration(seconds: 1),
    );
  }
}

/// 钱包卡片（金币余额）
class _twuiQdcIbci7 extends StatelessWidget {
  const _twuiQdcIbci7();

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
              '${t6OiTSG7jKr.wallet.tr}:',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF8A6600),
                fontWeight: FontWeight.w600,
              ),
            ),
            Obx(
              () => Text(
                tbut8icXHKmL.to.goldDisplay,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: tvk8DE0tZLG.textColorText9,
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
class _tcBpolSPSkV extends StatelessWidget {
  const _tcBpolSPSkV();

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
            _mWD3BrbfBkLF(
              iconPath: Assets.images.helpIco.path,
              title: t6OiTSG7jKr.helpAndFeedback.tr,
              onTap: () {
                // 进入 H5 容器页（当前为固定 URL）
                Get.toNamed(_obfStr(<int>[
                  207,
                  158,
                  205,
                  242,
                  107,
                  39,
                  172,
                  201,
                  192,
                  202,
                  35,
                  227
                ], <int>[
                  93,
                  149,
                  129,
                  30,
                  114
                ], <int>[
                  121,
                  52,
                  129,
                  52,
                  215,
                  197,
                  136,
                  36,
                  94,
                  211,
                  23,
                  223,
                  237,
                  166,
                  151,
                  11
                ]));
              },
            ),
            _mWD3BrbfBkLF(
              iconPath: Assets.images.settingIco.path,
              title: t6OiTSG7jKr.settings.tr,
              onTap: () {
                Get.toNamed(twwNknGA4Pt.settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _mWD3BrbfBkLF({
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
              color: tvk8DE0tZLG.textColorText5,
              matchTextDirection: true,
            ),
          ],
        ),
      ),
    );
  }
}
