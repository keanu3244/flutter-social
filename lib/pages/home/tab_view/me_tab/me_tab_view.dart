import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:inke_1v1_demo/data/models/user_models.dart';
import 'package:inke_1v1_demo/gen/assets.gen.dart';

import '../../../../constants/app_colors.dart';
import '../../../../constants/h5_web_link.dart';
import '../../../../core/logger/app_logger.dart';
import '../../../../i18n/index.dart';
import '../../../../pages/h5_web/h5_web_arguments.dart';
import '../../../../routes/app_routes.dart';
import '../../../../services/app_config_service.dart';
import '../../../../services/user_service.dart';
import '../../../../widgets/app_image.dart';
import '../../../../widgets/cached_image_helper.dart';
import '../../../../widgets/encrypted_asset_image.dart';
import 'me_tab_logic.dart';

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
        Container(color: AppColor.bgColorBg3.color),
        // 顶部背景图（在 Scaffold 外层，位于状态栏下方，覆盖到 AppBar 区域后面）
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SizedBox(
            width: double.infinity,
            height: headerHeight,
            child: AppImage.asset(
              name: Assets.images.headBg.path,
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
              top: MediaQuery.of(context).padding.top + 16.h,
            ),
            children: [
              SizedBox(height: 8.h),
              _UserHeaderCard(),
              SizedBox(height: 12.h),
              // 加白模式下隐藏钱包卡片
              Obx(() {
                if (AppConfigService.to.hasJiaBai) {
                  return const SizedBox.shrink();
                }
                return _WalletCard();
              }),
              Obx(() {
                // 加白模式下不需要钱包卡片下方的间距
                if (AppConfigService.to.hasJiaBai) {
                  return const SizedBox.shrink();
                }
                return SizedBox(height: 12.h);
              }),
              _EntryList(),
              SizedBox(height: 24.h),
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
      final uid = info?.uid.toString() ?? (UserService.to.uid?.toString() ?? '-');
      return GestureDetector(
        behavior: HitTestBehavior.opaque, // 让整块区域都能响应点击跳转
        onTap: () => _goSelfCenter(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 16.w,
            children: [
              CachedImageHelper.circleAvatar(
                url: portrait,
                size: 72.w,
                border: Border.all(color: Colors.white, width: 2.w),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4.w,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 4.w,
                      children: [
                        Flexible(
                          child: Text(
                            nick,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColor.textColorText10.color,
                            ),
                          ),
                        ),
                        if (info?.gender != null)
                          Container(
                            width: 12.w,
                            height: 12.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: info!.gender!.color,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: AppImage.asset(
                              name: info.gender!.icon.path,
                              width: 10.w,
                              height: 10.w,
                              fit: BoxFit.contain,
                              matchTextDirection: true,
                            ),
                          ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 2.w,
                      children: [
                        Text(
                          TranslationKeys.idLabel.trParams({'uid': uid}),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColor.textColorText5.color,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => _copy(uid),
                          child: AppImage.asset(
                            name: Assets.images.copyIco.path,
                            width: 16.w,
                            height: 16.w,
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
              AppImage.asset(
                name: Assets.images.rightArrowIco.path,
                width: 18.w,
                height: 18.w,
                fit: BoxFit.contain,
                matchTextDirection: true,
              ),
            ],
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
      appLogger.logger.e(
        '复制失败: $e',
        error: e,
        stackTrace: s,
      );
    }
  }

  void _goSelfCenter() {
    AppRoute.profileEdit.toNamed();
  }
}

/// 钱包卡片（金币余额）
class _WalletCard extends StatelessWidget {
  const _WalletCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppRoute.coinStore.toNamed();
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Container(
          width: double.infinity,
          height: 68.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            image: DecorationImage(
              image: EncryptedAssetImage(Assets.images.coinCardBg.path),
              fit: BoxFit.contain,
              matchTextDirection: true,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5.w,
            children: [
              Text(
                '${TranslationKeys.wallet.tr}:',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Color(0xFF8A6600),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Obx(
                () => Text(
                  UserService.to.goldDisplay,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.textColorText9.color,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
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
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            _entry(
              iconPath: Assets.images.helpIco.path,
              title: TranslationKeys.helpAndFeedback.tr,
              onTap: () {
                // 进入 H5 容器页（帮助与反馈）
                final uri = H5WebLink.helpAndFeedback.toUri();
                AppRoute.h5web.toNamed(
                  arguments: H5WebArguments(
                    url: uri.toString(),
                    isAppendedOriginalParams: true,
                  ),
                );
              },
            ),
            _entry(
              iconPath: Assets.images.settingIco.path,
              title: TranslationKeys.settings.tr,
              onTap: () {
                AppRoute.settings.toNamed();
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
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 13.h),
        child: Row(
          spacing: 8.w,
          children: [
            AppImage.asset(
              name: iconPath,
              width: 24.w,
              height: 24.w,
              fit: BoxFit.contain,
            ),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF222222),
                ),
              ),
            ),
            // 使用 Image.asset 的 matchTextDirection 支持 RTL 自动镜像
            AppImage.asset(
              name: Assets.images.rightArrowIco.path,
              width: 18.w,
              height: 18.w,
              fit: BoxFit.contain,
              color: AppColor.textColorText5.color,
              matchTextDirection: true,
            ),
          ],
        ),
      ),
    );
  }
}
