
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';
import '../constants/recharge_from.dart';
import '../i18n/translation_keys.dart';
import '../services/goods_service.dart';
import '../core/logger/app_logger.dart';
import '../pages/coin_store/widgets/coin_store_shared_widgets.dart';
import '../services/user_service.dart';
import '../gen/assets.gen.dart';

/// 金币商店底部弹窗
/// 内容与金币商店页面一致，但不包含顶部的钱包余额卡片。
class CoinStoreBottomSheet extends StatelessWidget {
  const CoinStoreBottomSheet({super.key, required this.from});

  final RechargeFrom from;

  static const String _tag = 'coin-store-bottom-sheet';

  /// 展示全局底部弹窗
  static Future<void> show({required RechargeFrom from}) async {
    // 简单埋点
    appLogger.d('金币商店弹窗曝光 from=${from.path}');
    await SmartDialog.show(
      tag: _tag,
      alignment: Alignment.bottomCenter,
      keepSingle: true,
      maskColor: Colors.black.withValues(alpha: 0.45),
      useAnimation: true,
      clickMaskDismiss: true,
      builder: (_) => CoinStoreBottomSheet(from: from),
    );
  }

  /// 关闭弹窗
  static Future<void> dismiss() => SmartDialog.dismiss(tag: _tag);

  @override
  Widget build(BuildContext context) {
    final GoodsService goods = GoodsService.to;
    final double sheetHeight = 558.h;
    // 仅为底部操作栏预留空间（操作栏内部已处理安全区），不再额外适配安全区
    final double bottomReserved = 44.w + 36.w + 12.w;

    return Material(
      color: Colors.transparent,
      child: Container(
        height: sheetHeight,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
          ),
        ),
        child: Column(
          children: [
            _SheetHeader(onClose: dismiss),
            Expanded(
              child: Stack(
                children: [
                  ListView(
                    padding: EdgeInsets.fromLTRB(0, 0, 0, bottomReserved),
                    children: [
                      // 弹窗模式下不再展示列表顶部的“支付渠道”标题，已移动到头部栏左侧
                      PaymentChannelsContainer(
                        child: ChannelGrid(controller: goods),
                      ),
                      SizedBox(height: 12.w),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: FirstChargeBanner(goods: goods),
                      ),
                      SizedBox(height: 18.w),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: ProductGrid(controller: goods),
                      ),
                    ],
                  ),
                  BottomActionBar(
                    controller: goods,
                    fullWidth: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 顶部栏：标题+关闭
class _SheetHeader extends StatelessWidget {
  const _SheetHeader({required this.onClose});
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 8.w, 8.w, 8.w),
      child: Row(
        children: [
          // 左侧：支付渠道标题
          Text(
            TranslationKeys.coinStoreChannels.tr,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColor.textColorText10.color,
            ),
          ),
          SizedBox(width: 12.w),
          // 中间：金币图标 + 余额（靠左显示，可省略号）
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Assets.images.coinsIco.image(width: 16.w, height: 16.w),
                SizedBox(width: 6.w),
                Expanded(
                  child: Obx(() => Text(
                        UserService.to.goldDisplay,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColor.secondaryColorSecondaryOrange.color,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          height: 1.17,
                        ),
                      )),
                ),
              ],
            ),
          ),
          SizedBox(width: 8.w),
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close),
            color: AppColor.textColorText4.color,
            iconSize: 20.w,
            tooltip: TranslationKeys.chatClearCloseButton.tr,
          ),
        ],
      ),
    );
  }
}

// 内容区公共组件已抽取至
// lib/pages/coin_store/widgets/coin_store_shared_widgets.dart
