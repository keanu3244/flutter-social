import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../features/first_charge/first_charge_feature.dart';
import '../../../gen/assets.gen.dart';
import '../../../services/goods_service.dart';
import '../../../widgets/app_image.dart';
import '../../../widgets/first_charge_dialog.dart';

/// 首页首充浮窗组件
/// 当存在首充商品时显示在首页右下角，点击弹出首充弹窗
class HomeFirstChargeFloating extends StatelessWidget {
  const HomeFirstChargeFloating({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;
    final bool isArabic = Get.locale?.languageCode == 'ar';

    // 根据语言选择对应的浮窗图片
    final AssetGenImage floatingImage = isArabic
        ? Assets.images.firstCharge.homepageFloatingWindowAr
        : Assets.images.firstCharge.homepageFloatingWindow;

    return Obx(() {
      final FirstChargeFeature feature = FirstChargeFeature.to;
      // 仅在首充可用时显示浮窗
      if (!feature.isAvailable) {
        return const SizedBox.shrink();
      }

      return Align(
        alignment: isRtl ? Alignment.bottomLeft : Alignment.bottomRight,
        child: Padding(
          padding: EdgeInsets.only(bottom: 100.w),
          child: GestureDetector(
            onTap: () {
              final GoodsService goods = GoodsService.to;
              goods.trackFirstRechargeEnterClick();
              FirstChargeDialog.show(goods, feature);
            },
            child: AppImage.asset(
              name: floatingImage.path,
              width: 76.w,
              height: 76.w,
              fit: BoxFit.contain,
            ),
          ),
        ),
      );
    });
  }
}
