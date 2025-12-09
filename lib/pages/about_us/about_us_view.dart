import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:app_icon_provider/app_icon_provider.dart';

import '../../constants/app_colors.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/index.dart';
import '../../constants/h5_web_link.dart';
import '../../widgets/app_image.dart';
import 'about_us_logic.dart';

/// 关于我们页面
class AboutUsView extends GetView<AboutUsLogic> {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 44.w,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Text(
          TranslationKeys.aboutUs.tr,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w500,
            color: AppColor.textColorText10.color,
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 32.w),
              _AppInfoCard(controller: controller),
              SizedBox(height: 40.w),
              _ListItem(
                title: TranslationKeys.aboutPrivacyAgreement.tr,
                onTap: () => controller.openH5(H5WebLink.privacyAgreement),
              ),
              SizedBox(height: 12.w),
              _ListItem(
                title: TranslationKeys.aboutUserAgreement.tr,
                onTap: () => controller.openH5(H5WebLink.userAgreement),
              ),
              SizedBox(height: 12.w),
              _ListItem(
                title: TranslationKeys.aboutApplicationVersion.tr,
                trailing: Obx(
                  () => Text(
                    'v${controller.versionLabel}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColor.textColorText9.color,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.w),
              _ListItem(
                title: TranslationKeys.aboutEnterOfficialWebsite.tr,
                onTap: () => controller.openH5(H5WebLink.officialWebsite),
              ),
              SizedBox(height: 24.w),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppInfoCard extends StatelessWidget {
  const _AppInfoCard({required this.controller});

  final AboutUsLogic controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final String appName = controller.appName;
      final String version = controller.versionLabel;

      return Column(
        children: [
          _buildIcon(controller),
          SizedBox(height: 8.w),
          Column(
            children: [
              Text(
                appName,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textColorText9.color,
                ),
              ),
              SizedBox(height: 2.w),
              Text(
                'v$version',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColor.textColorText5.color,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  Widget _buildIcon(AboutUsLogic controller) {
    return AppIconImage(
      size: 120.w,
      borderRadius: BorderRadius.circular(12.w),
      placeholderColor: const Color(0xFFD9D9D9),
    );
  }
}

class _ListItem extends StatelessWidget {
  const _ListItem({required this.title, this.trailing, this.onTap});

  final String title;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.w),
      child: Container(
        height: 40.w,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 0),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColor.textColorText9.color,
                ),
              ),
            ),
            if (trailing != null) ...[trailing!, SizedBox(width: 8.w)],
            AppImage.asset(
              name: Assets.images.rightArrowIco.path,
              width: 16.w,
              height: 16.w,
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
