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

class MeTabView extends StatefulWidget {
  const MeTabView({super.key});

  @override
  State<MeTabView> createState() => _MeTabViewState();
}

class _MeTabViewState extends State<MeTabView> {
  late final String _tag;

  @override
  void initState() {
    super.initState();
    _tag = UniqueKey().toString();
    Get.put(MeTabLogic(), tag: _tag);
  }

  @override
  void dispose() {
    Get.delete<MeTabLogic>(tag: _tag);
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
        Container(color: AppColors.bgColorBg3),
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
              _UserHeaderCard(),
              const SizedBox(height: 12),
              _WalletCard(),
              const SizedBox(height: 12),
              _EntryList(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}

/// 用户信息卡片（头像/昵称/性别/ID 与右侧箭头）
class _UserHeaderCard extends StatelessWidget {
  const _UserHeaderCard();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final info = UserService.to.userInfo;
      final portrait = info?.portrait ?? '';
      final nick = info?.nick ?? TranslationKeys.notLoggedIn.tr;
      final uid =
          info?.uid?.toString() ?? (UserService.to.uid?.toString() ?? '-');
      final isFemale = info?.gender?.code == 1;
      final avatar = portrait.isNotEmpty
          ? NetworkImage(portrait)
          : Assets.images.emptyIco.provider();

      return GestureDetector(
        onTap: () => _goSelfCenter(),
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
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textColorText10,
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
                            TranslationKeys.idLabel.trParams({'uid': uid}),
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textColorText5,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _copy(uid),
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

  void _copy(String text) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
      SmartDialog.showToast(
        TranslationKeys.copySuccess.trParams({'text': text}),
      );
    } catch (e, s) {
      appLogger.e('复制失败: $e', e, s);
    }
  }

  void _goSelfCenter() {
    // 占位：自中心页面暂未实现
    Get.rawSnackbar(
      message: TranslationKeys.profileDeveloping.tr,
      duration: const Duration(seconds: 1),
    );
  }
}

/// 钱包卡片（金币余额）
class _WalletCard extends StatelessWidget {
  const _WalletCard();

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
              '${TranslationKeys.wallet.tr}:',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF8A6600),
                fontWeight: FontWeight.w600,
              ),
            ),
            Obx(
              () => Text(
                UserService.to.goldDisplay,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textColorText9,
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
class _EntryList extends StatelessWidget {
  const _EntryList();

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
            _entry(
              iconPath: Assets.images.helpIco.path,
              title: TranslationKeys.helpAndFeedback.tr,
              onTap: () {
                // 进入 H5 容器页（当前为固定 URL）
                Get.toNamed('/h5_b');
              },
            ),
            _entry(
              iconPath: Assets.images.settingIco.path,
              title: TranslationKeys.settings.tr,
              onTap: () {
                Get.toNamed(AppRoutes.settings);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _entry({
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
              color: AppColors.textColorText5,
              matchTextDirection: true,
            ),
          ],
        ),
      ),
    );
  }
}
