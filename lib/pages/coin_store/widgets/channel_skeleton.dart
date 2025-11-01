import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../constants/app_colors.dart';
import 'skeleton_box.dart';

/// 渠道骨架，占位列表高度并保持布局稳定
class ChannelGridSkeleton extends StatelessWidget {
  const ChannelGridSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const int columns = 2;
        const int rows = 3;
        final double crossSpacing = 12.w;
        final double mainSpacing = 8.h;
        final double itemHeight = 38.h;
        final double availableWidth = constraints.maxWidth - crossSpacing;
        final double childAspectRatio =
            (availableWidth / columns) / itemHeight;
        final double totalHeight =
            rows * itemHeight + (rows - 1) * mainSpacing;

        return SizedBox(
          height: totalHeight,
          child: GridView.builder(
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: crossSpacing,
              mainAxisSpacing: mainSpacing,
              childAspectRatio: childAspectRatio,
            ),
            itemCount: columns * rows,
            itemBuilder: (context, index) => const _ChannelSkeletonCard(),
          ),
        );
      },
    );
  }
}

/// 单个渠道骨架卡片
class _ChannelSkeletonCard extends StatelessWidget {
  const _ChannelSkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColor.borderColorBorder1.color,
          width: 1,
        ),
      ),
      alignment: Alignment.center,
      child: SkeletonBox(width: 94.w, height: 18.h),
    );
  }
}
