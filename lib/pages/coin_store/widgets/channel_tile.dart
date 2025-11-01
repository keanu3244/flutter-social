import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import '../../../data/models/pay_models.dart';

/// 渠道卡片：显示支付渠道 logo/文案与选中态
class ChannelTile extends StatelessWidget {
  const ChannelTile({
    super.key,
    required this.channel,
    required this.selected,
    required this.onTap,
  });

  final MannerItem channel;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String? iconUrl = channel.icon;
    final Widget child;
    // 优先展示渠道配置的图标，失败时回退到文本
    if (iconUrl != null && iconUrl.isNotEmpty) {
      child = ExtendedImage.network(
        iconUrl,
        width: 94.w,
        height: 30.h,
        fit: BoxFit.contain,
        cache: true,
        loadStateChanged: (ExtendedImageState state) {
          switch (state.extendedImageLoadState) {
            case LoadState.loading:
              return const Center(
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            case LoadState.completed:
              return state.completedWidget;
            case LoadState.failed:
              return _buildFallback();
          }
        },
      );
    } else {
      child = _buildFallback();
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: selected
                ? AppColor.primaryColorPrimary.color
                : AppColor.borderColorBorder1.color,
            width: selected ? 1.5 : 1,
          ),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }

  /// 图标缺失或加载失败时的默认文案
  Widget _buildFallback() {
    return Text(
      channel.mannerName ?? '',
      style: TextStyle(
        fontSize: 14.sp,
        color: AppColor.textColorText7.color,
      ),
      textAlign: TextAlign.center,
    );
  }
}
