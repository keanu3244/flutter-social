import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

import '../../../constants/app_colors.dart';
import '../../../data/models/status_models.dart';
import '../../../data/models/user_models.dart';
import '../../../gen/assets.gen.dart';
import '../../../i18n/index.dart';
import '../../../widgets/app_image.dart';
import '../../../widgets/encrypted_asset_image.dart';

/// 用户基本信息与签名区域，保持与原页面一致的展示效果。
class UserProfileInfoSection extends StatelessWidget {
  const UserProfileInfoSection({
    super.key,
    required this.userInfo,
    required this.status,
  });

  final UserInfo userInfo;
  final StatusClientShow? status;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ProfileInfo(userInfo: userInfo, status: status),
        SizedBox(height: 16.h),
        _Signature(description: userInfo.description),
      ],
    );
  }
}

/// 用户信息骨架屏（简约灰块），用于首屏加载阶段。
class UserProfileInfoSkeleton extends StatelessWidget {
  const UserProfileInfoSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final base = Colors.grey.shade300;
    final highlight = Colors.grey.shade100;
    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _skeletonLine(width: 180.w, height: 22.h),
          SizedBox(height: 8.h),
          Row(
            spacing: 8.w,
            children: [
              _skeletonCapsule(width: 90.w, height: 18.h),
              _skeletonBox(width: 16.w, height: 16.w),
              _skeletonBox(width: 1.w, height: 10.w),
              _skeletonCapsule(width: 60.w, height: 16.h),
            ],
          ),
          SizedBox(height: 16.h),
          _skeletonParagraph(lines: 2),
        ],
      ),
    );
  }

  Widget _skeletonLine({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(6.r),
      ),
    );
  }

  Widget _skeletonBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(6.r),
      ),
    );
  }

  Widget _skeletonCapsule({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(height / 2),
      ),
    );
  }

  Widget _skeletonParagraph({required int lines}) {
    return Column(
      spacing: 8.h,
      children: List.generate(
        lines,
        (index) => _skeletonLine(
          width: index == lines - 1 ? 220.w : double.infinity,
          height: 14.h,
        ),
      ),
    );
  }
}

class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo({required this.userInfo, this.status});
  final UserInfo userInfo;
  final StatusClientShow? status;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8.h,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: userInfo.nick,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColor.textColorText10.color,
                ),
              ),
              WidgetSpan(child: SizedBox(width: 5.w)),
              if (userInfo.gender != null)
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: IntrinsicWidth(
                    child: Container(
                      height: 16.w,
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      decoration: BoxDecoration(
                        color: userInfo.gender!.color,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      alignment: Alignment.center,
                      child: Row(
                        spacing: 2.w,
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          AppImage.asset(
                          name: userInfo.gender!.icon.path,
                            width: 12.w,
                            height: 12.w,
                            fit: BoxFit.contain,
                            matchTextDirection: true,
                          ),
                          Text(
                            userInfo.age.toString(),
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColor.textColorText0.color,
                              height: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              WidgetSpan(child: SizedBox(width: 5.w)),
              if ((userInfo.countryFlag ?? '').isNotEmpty)
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: AppImage.network(
                    url: userInfo.countryFlag!,
                    width: 20.w,
                    height: 20.w,
                    fit: BoxFit.contain,
                  ),
                ),
            ],
          ),
        ),
        Row(
          spacing: 8.w,
          children: [
            Container(
              height: 18.w,
              decoration: BoxDecoration(
                color: AppColor.fillColorFillGrey1.color,
                borderRadius: BorderRadius.circular(9.r),
              ),
              child: Row(
                spacing: 3.w,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 18.w,
                    height: 18.w,
                    decoration: BoxDecoration(
                      color: AppColor.primaryColorPrimaryLightDefault.color,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'ID',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColor.primaryColorPrimary.color,
                      ),
                    ),
                  ),
                  Text(
                    userInfo.uid.toString(),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColor.textColorText8.color,
                      height: 1,
                    ),
                  ),
                  SizedBox(width: 6.w),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => _copyUid(userInfo.uid),
              child: AppImage.asset(
                name: Assets.images.copyIco.path,
                width: 16.w,
                height: 16.w,
                fit: BoxFit.contain,
                matchTextDirection: true,
              ),
            ),
            Container(
              width: 1.w,
              height: 10.w,
              color: AppColor.fillColorFillGrey3.color,
            ),
            if (status != null) _StatusBadge(status: status!),
          ],
        ),
      ],
    );
  }

  void _copyUid(num uid) {
    Clipboard.setData(ClipboardData(text: uid.toString())).then((_) {
      SmartDialog.showToast(
        TranslationKeys.copySuccess.trParams({'text': uid.toString()}),
      );
    });
  }
}

class _Signature extends StatelessWidget {
  const _Signature({required this.description});
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: EncryptedAssetImage(
            Assets.images.personalizedSignatureBackground.path,
          ),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12.w,
        children: [
          Text(
            TranslationKeys.personalSignature.tr,
            style: TextStyle(
              fontSize: 18.sp,
              fontFamily: 'Avenir Next',
              fontWeight: FontWeight.w500,
              height: 1.33,
            ),
          ),
          Text(
            description.isEmpty ? "" : description,
            style: TextStyle(
              color: AppColor.textColorText7.color,
              fontSize: 14.sp,
              fontFamily: 'Avenir Next',
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ).paddingAll(16.w),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final StatusClientShow status;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 16.h,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        spacing: 3.w,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _StatusDot(colorHex: status.statusColor),
          Text(
            _statusText,
            style: TextStyle(
              fontSize: 12.sp,
              color: _textColor,
              fontWeight: FontWeight.w600,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  String get _statusText {
    final String txt = status.showText;
    if (txt.trim().isEmpty) return TranslationKeys.online.tr;
    return txt.trim();
  }

  Color get _backgroundColor {
    final String colorStr = status.statusBgColor;
    if (colorStr.isEmpty) return const Color(0xFF24C18E);
    return _parseColor(colorStr, fallback: const Color(0xFF24C18E));
  }

  Color get _textColor {
    final String colorStr = status.statusColor;
    if (colorStr.isEmpty) return const Color(0xFFFFFFFF);
    return _parseColor(colorStr, fallback: const Color(0xFFFFFFFF));
  }

  Color _parseColor(String hex, {required Color fallback}) {
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xff')));
    } catch (_) {
      return fallback;
    }
  }
}

class _StatusDot extends StatelessWidget {
  const _StatusDot({required this.colorHex});
  final String colorHex;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6.w,
      height: 6.w,
      decoration: BoxDecoration(
        color: _parseColor(colorHex),
        shape: BoxShape.circle,
      ),
    );
  }

  Color _parseColor(String hex) {
    if (hex.isEmpty) return Colors.white;
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xff')));
    } catch (_) {
      return Colors.white;
    }
  }
}
