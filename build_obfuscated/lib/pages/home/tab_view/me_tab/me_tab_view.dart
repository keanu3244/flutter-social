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

class tI2cZIb56iE3 extends StatefulWidget {
  const tI2cZIb56iE3({super.key});

  @override
  State<tI2cZIb56iE3> createState() => _tswTNHbKSEFZ();
}

class _tswTNHbKSEFZ extends State<tI2cZIb56iE3> {
  late final String _fmVfJL9gQHl;

  @override
  void initState() {
    super.initState();
    _fmVfJL9gQHl = UniqueKey().toString();
    Get.put(tzAHzYb4R9CX(), tag: _fmVfJL9gQHl);
  }

  @override
  void dispose() {
    Get.delete<tzAHzYb4R9CX>(tag: _fmVfJL9gQHl);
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
        Container(color: tLr9G3OziNf.bgColorBg3),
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
              _t0iKBkz8PD9(),
              const SizedBox(height: 12),
              _tGOzRfcwxm8I(),
              const SizedBox(height: 12),
              _tOBFh66e9NJ(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}

/// 用户信息卡片（头像/昵称/性别/ID 与右侧箭头）
class _t0iKBkz8PD9 extends StatelessWidget {
  const _t0iKBkz8PD9();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final info = tGzFj3bvSc8k.to.userInfo;
      final portrait = info?.portrait ?? '';
      final nick = info?.nick ?? t04d77UscPe.notLoggedIn.tr;
      final uid = info?.uid?.toString() ??
          (tGzFj3bvSc8k.to.uid?.toString() ??
              _obfStr(<int>[
                182,
                93,
                126,
                22,
                178,
                189,
                208,
                175,
                219,
                187,
                14,
                32
              ], <int>[
                239
              ], <int>[
                44,
                49,
                127,
                203,
                92,
                22,
                102,
                185,
                146,
                188,
                42,
                12,
                57,
                217,
                215,
                67
              ]));
      final isFemale = info?.gender?.code == 1;
      final avatar = portrait.isNotEmpty
          ? NetworkImage(portrait)
          : Assets.images.emptyIco.provider();

      return GestureDetector(
        onTap: () => _mjErEkbnrUZW(),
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
                                color: tLr9G3OziNf.textColorText10,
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
                            t04d77UscPe.idLabel.trParams({'uid': uid}),
                            style: TextStyle(
                              fontSize: 12,
                              color: tLr9G3OziNf.textColorText5,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _mBOrttbFmYGN(uid),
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

  void _mBOrttbFmYGN(String pGuPx2mrXtl) async {
    try {
      await Clipboard.setData(ClipboardData(text: pGuPx2mrXtl));
      SmartDialog.showToast(
        t04d77UscPe.copySuccess.trParams({'text': pGuPx2mrXtl}),
      );
    } catch (e, s) {
      vSHuVqccsSzm.e('复制失败: $e', e, s);
    }
  }

  void _mjErEkbnrUZW() {
    // 占位：自中心页面暂未实现
    Get.rawSnackbar(
      message: t04d77UscPe.profileDeveloping.tr,
      duration: const Duration(seconds: 1),
    );
  }
}

/// 钱包卡片（金币余额）
class _tGOzRfcwxm8I extends StatelessWidget {
  const _tGOzRfcwxm8I();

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
              '${t04d77UscPe.wallet.tr}:',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF8A6600),
                fontWeight: FontWeight.w600,
              ),
            ),
            Obx(
              () => Text(
                tGzFj3bvSc8k.to.goldDisplay,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: tLr9G3OziNf.textColorText9,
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
class _tOBFh66e9NJ extends StatelessWidget {
  const _tOBFh66e9NJ();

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
            _mWMRBXbvchkkb(
              iconPath: Assets.images.helpIco.path,
              title: t04d77UscPe.helpAndFeedback.tr,
              onTap: () {
                // 进入 H5 容器页（当前为固定 URL）
                Get.toNamed(_obfStr(<int>[
                  195,
                  36,
                  0,
                  169,
                  71,
                  238,
                  88,
                  159,
                  214,
                  119,
                  35,
                  178
                ], <int>[
                  157,
                  77,
                  72,
                  11,
                  91
                ], <int>[
                  103,
                  223,
                  35,
                  40,
                  3,
                  243,
                  179,
                  172,
                  27,
                  183,
                  217,
                  85,
                  113,
                  206,
                  159,
                  194
                ]));
              },
            ),
            _mWMRBXbvchkkb(
              iconPath: Assets.images.settingIco.path,
              title: t04d77UscPe.settings.tr,
              onTap: () {
                Get.toNamed(tSCXRu63Vob.settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _mWMRBXbvchkkb({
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
              color: tLr9G3OziNf.textColorText5,
              matchTextDirection: true,
            ),
          ],
        ),
      ),
    );
  }
}
