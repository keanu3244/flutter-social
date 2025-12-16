import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 主播卡片骨架屏
///
/// 带呼吸动画效果，用于首屏加载时的占位显示
class AnchorCardSkeleton extends StatefulWidget {
  const AnchorCardSkeleton({super.key});

  @override
  State<AnchorCardSkeleton> createState() => _AnchorCardSkeletonState();
}

class _AnchorCardSkeletonState extends State<AnchorCardSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  static const Color _baseColor = Color(0xFFEDEDED);
  static const Color _highlightColor = Color(0xFFF5F5F5);

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, _) {
        final double t = _animation.value;
        final Color bgColor = Color.lerp(_baseColor, _highlightColor, t)!;
        final Color chipColor = Color.lerp(
          const Color(0xFFDDDDDD),
          const Color(0xFFEAEAEA),
          t,
        )!;
        final Color bar1Color = Colors.white.withValues(alpha: 0.55 + 0.15 * t);
        final Color bar2Color = Colors.white.withValues(alpha: 0.30 + 0.15 * t);
        final Color fabColor = Colors.white.withValues(alpha: 0.45 + 0.15 * t);

        return ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 背景
              Container(color: bgColor),
              // 左上角徽标占位
              Positioned(
                top: 8.w,
                left: 8.w,
                child: Container(
                  width: 64.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    color: chipColor,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
              // 底部信息占位
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Color.fromARGB(160, 0, 0, 0),
                        Color.fromARGB(0, 0, 0, 0),
                      ],
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 16.sp,
                              width: 120.w,
                              decoration: BoxDecoration(
                                color: bar1Color,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Container(
                              height: 12.sp,
                              width: 80.w,
                              decoration: BoxDecoration(
                                color: bar2Color,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: fabColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// 骨架屏网格
///
/// 用于在加载 Tab 配置或列表数据时显示
class AnchorSkeletonGrid extends StatelessWidget {
  const AnchorSkeletonGrid({
    super.key,
    this.itemCount = 6,
    this.padding,
  });

  final int itemCount;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 16.w),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 332 / 458,
        ),
        itemCount: itemCount,
        itemBuilder: (_, _) => const AnchorCardSkeleton(),
      ),
    );
  }
}

/// Sliver 版骨架屏网格
class SliverAnchorSkeletonGrid extends StatelessWidget {
  const SliverAnchorSkeletonGrid({
    super.key,
    this.itemCount = 6,
  });

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 332 / 458,
        ),
        delegate: SliverChildBuilderDelegate(
          (_, _) => const AnchorCardSkeleton(),
          childCount: itemCount,
          addAutomaticKeepAlives: false,
          addRepaintBoundaries: true,
          addSemanticIndexes: false,
        ),
      ),
    );
  }
}
