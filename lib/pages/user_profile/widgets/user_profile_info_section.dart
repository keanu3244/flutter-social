import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import '../../../constants/app_colors.dart';
import '../../../data/models/status_models.dart';
import '../../../data/models/user_models.dart';
import '../../../gen/assets.gen.dart';
import '../../../i18n/index.dart';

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
        const SizedBox(height: 16),
        _Signature(description: userInfo.description),
      ],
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
      spacing: 8,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: userInfo.nick,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textColorText10,
                ),
              ),
              const WidgetSpan(child: SizedBox(width: 5)),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: IntrinsicWidth(
                  child: Container(
                    height: 16,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: userInfo.gender == Gender.female
                          ? AppColors.secondaryColorSecondaryRed
                          : AppColors.v05BuleV05Bule6,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      spacing: 2,
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          userInfo.gender == Gender.female
                              ? Assets.images.femaleIco.path
                              : Assets.images.maleIco.path,
                          width: 12,
                          height: 12,
                          fit: BoxFit.contain,
                        ),
                        Text(
                          userInfo.age.toString(),
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textColorText0,
                            height: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const WidgetSpan(child: SizedBox(width: 5)),
              if (userInfo.countryFlag.isNotEmpty)
                WidgetSpan(
                  alignment: PlaceholderAlignment.middle,
                  child: ExtendedImage.network(
                    userInfo.countryFlag,
                    width: 16,
                    height: 16,
                    fit: BoxFit.contain,
                    cache: true,
                  ),
                ),
            ],
          ),
        ),
        Row(
          spacing: 8,
          children: [
            Container(
              height: 18,
              decoration: BoxDecoration(
                color: AppColors.fillColorFillGrey1,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Row(
                spacing: 3,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColorPrimaryLightDefault,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'ID',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primaryColorPrimary,
                      ),
                    ),
                  ),
                  Text(
                    userInfo.uid.toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textColorText8,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
            ),
            GestureDetector(
              onTap: () => _copyUid(userInfo.uid),
              child: Assets.images.copyIco.image(
                width: 16,
                height: 16,
                fit: BoxFit.contain,
                matchTextDirection: true,
              ),
            ),
            Container(
              width: 2,
              height: 10,
              color: AppColors.fillColorFillGrey3,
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          TranslationKeys.personalSignature.tr,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF222222),
          ),
        ),
        Text(
          description.isEmpty ? TranslationKeys.noData.tr : description,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF666666),
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final StatusClientShow status;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 16,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        spacing: 3,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _StatusDot(colorHex: status.statusColor),
          Text(
            _statusText,
            style: TextStyle(
              fontSize: 12,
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
      width: 6,
      height: 6,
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
