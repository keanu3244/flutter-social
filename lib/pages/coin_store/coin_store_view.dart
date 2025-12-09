import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../i18n/index.dart';
import '../../gen/assets.gen.dart';
import '../../services/goods_service.dart';
import './widgets/coin_store_shared_widgets.dart';
import '../../widgets/encrypted_asset_image.dart';

class CoinStoreView extends GetView<GoodsService> {
  const CoinStoreView({super.key});

  @override
  Widget build(BuildContext context) {
    final EdgeInsets padding = MediaQuery.of(context).padding;
    final double bottomReserved = 44.w + 36.w + padding.bottom + 16.w;

    return Scaffold(
      backgroundColor: Colors.white,
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: EncryptedAssetImage(Assets.images.headBg.path),
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                _CustomAppBar(
                  title: TranslationKeys.coinStoreTitle.tr,
                  onHistoryTap: controller.openHistory,
                ),
                const WalletCard(),
                Expanded(
                  child: Stack(
                    children: [
                      ListView(
                        padding: EdgeInsets.fromLTRB(
                          0,
                          12.w,
                          0,
                          bottomReserved,
                        ),
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: SectionHeader(
                              title: TranslationKeys.coinStoreChannels.tr,
                            ),
                          ),
                          SizedBox(height: 6.w),
                          PaymentChannelsContainer(
                            child: ChannelGrid(controller: controller),
                          ),
                          SizedBox(height: 12.w),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: FirstChargeBanner(goods: controller),
                          ),
                          SizedBox(height: 8.w),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: ProductGrid(controller: controller),
                          ),
                        ],
                      ),
                      BottomActionBar(controller: controller),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _CustomAppBar({required this.title, this.onHistoryTap});

  final String title;
  final VoidCallback? onHistoryTap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w500,
          color: AppColor.textColorText10.color,
        ),
      ),
      centerTitle: true,
      actions: [
        if (onHistoryTap != null)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onHistoryTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                TranslationKeys.coinStoreHistory.tr,
                style: TextStyle(
                  fontSize: 16.sp,
                  color: AppColor.textColorText7.color,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppBar().preferredSize.height);
}
