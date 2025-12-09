import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../gen/assets.gen.dart';
import '../../i18n/translation_keys.dart';
import '../../widgets/app_image.dart';

/// 首充规则页：遵循 Figma 7498-24573 的排版与背景
class FirstChargeRuleView extends StatelessWidget {
  const FirstChargeRuleView({super.key});

  @override
  Widget build(BuildContext context) {
    final Color textColor = AppColor.textColorText9.color;
    final TextStyle contentStyle = TextStyle(
      fontSize: 14.sp,
      height: 24 / 14,
      color: textColor,
      fontFamily: 'Avenir Next',
      fontWeight: FontWeight.w500,
    );

    // 与首页相同的背景图高度计算
    final double screenWidth = MediaQuery.of(context).size.width;
    final double headerHeight = screenWidth * (801 / 1501);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 顶部背景图，与首页保持一致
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
          SafeArea(
            child: Column(
              children: [
                _Header(textColor: textColor),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(16.w, 8.w, 16.w, 24.w),
                    child: Text(
                      TranslationKeys.coinStoreFirstChargeRuleContent.tr,
                      style: contentStyle,
                    ),
                  ),
                ),
                _BottomGrabber(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 顶部标题栏：左侧返回，居中标题
class _Header extends StatelessWidget {
  const _Header({required this.textColor});

  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 88.w, // 状态栏 + 导航栏高度
      child: Column(
        children: [
          SizedBox(height: 12.w),
          SizedBox(
            height: 44.w,
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 16.w),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 20.w,
                      color: textColor,
                    ),
                    onPressed: () => Get.back<void>(),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      TranslationKeys.coinStoreFirstChargeFaq.tr,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: textColor,
                        fontFamily: 'Avenir Next',
                        height: 24 / 18,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 48.w), // 保持标题居中
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 底部小横条，模拟系统手势条区域
class _BottomGrabber extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SizedBox(
        height: 34.w,
        child: Center(
          child: Container(
            width: 135.w,
            height: 5.w,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(100.w),
            ),
          ),
        ),
      ),
    );
  }
}
