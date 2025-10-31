import 'dart:async';
import 'dart:convert';

import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../constants/app_colors.dart';
import '../../../../core/logger/app_logger.dart';
import '../../../../data/models/im_models.dart' as im;
import '../../../../gen/fonts.gen.dart';
import '../../../../i18n/index.dart';
import '../../../../widgets/rtl_mirror.dart';

/// 卡片消息 UI 与交互实现。
class CardMessageContent extends StatelessWidget {
  const CardMessageContent({
    super.key,
    required this.content,
    required this.isMine,
  });

  final im.CardMessageContentData? content;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final String? title = _decodeUtf8FromLatin1(content?.title);
    final String? text = _decodeUtf8FromLatin1(content?.text);
    final String? imageUrl = content?.imageUrl;
    final bool hasTitle = title != null && title.isNotEmpty;
    final bool hasText = text != null && text.isNotEmpty;
    final bool hasImage = imageUrl != null && imageUrl.isNotEmpty;
    final String? link = content?.link?.trim();
    final bool hasLink = link != null && link.isNotEmpty;
    final BorderRadius radius = _buildRadius(context);
    if (!hasImage && !hasTitle && !hasText && !hasLink) {
      return const SizedBox.shrink();
    }

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 260.w),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: radius,
          onTap: hasLink ? () => unawaited(_handleLinkTap()) : null,
          child: Ink(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: radius,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  offset: const Offset(0, 2),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (hasImage)
                  ClipRRect(
                    borderRadius: BorderRadius.only(
                      topLeft: radius.topLeft,
                      topRight: radius.topRight,
                    ),
                    child: ExtendedImage.network(
                      imageUrl,
                      width: double.infinity,
                      height: _resolveImageHeight(),
                      fit: BoxFit.cover,
                    ),
                  ),
                if (hasTitle)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      12.w,
                      12.w,
                      12.w,
                      0,
                    ),
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColor.textColorText9.color,
                        fontFamily: FontFamily.avenirNext,
                      ),
                    ),
                  ),
                if (hasText)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      12.w,
                      hasTitle ? 8.w : 12.w,
                      12.w,
                      hasLink ? 0 : 12.w,
                    ),
                    child: Text(
                      text,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColor.textColorText6.color,
                        fontFamily: FontFamily.avenirNext,
                      ),
                    ),
                  ),
                if (hasLink)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      12.w,
                      12.w,
                      12.w,
                      8.w,
                    ),
                    child: Container(
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: Color(0xFFF2F2F2), width: 1),
                        ),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 10.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              TranslationKeys.chatCardClickToView.tr,
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                color: AppColor.textColorText6.color,
                              ),
                            ),
                          ),
                          RtlMirror(
                            child: Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 12.sp,
                              color: Color(0xFF808080),
                              textDirection: TextDirection.ltr,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _resolveImageHeight() {
    final int? height = content?.imageHeight;
    final int? width = content?.imageWidth;
    if (height == null || height <= 0 || width == null || width <= 0) {
      return 140.w;
    }
    final double ratio = height / width;
    final double base = 260.w;
    if (ratio <= 0) return 140.w;
    final double clamped = ratio.clamp(0.3, 2.0).toDouble();
    return base * clamped;
  }

  Future<void> _handleLinkTap() async {
    final String? raw = content?.link?.trim();
    if (raw == null || raw.isEmpty) return;
    try {
      final Uri uri = Uri.parse(raw);
      final Map<String, String> params = uri.queryParameters;
      if (params['pname'] != 'web') return;

      final String? encodedUrl = params['url'];
      if (encodedUrl == null || encodedUrl.isEmpty) return;
      final Uri target = Uri.parse(Uri.decodeComponent(encodedUrl));
      final bool openExternal = params['outsize'] == '1';

      if (openExternal) {
        if (!await launchUrl(target, mode: LaunchMode.externalApplication)) {
          appLogger.w('外部浏览器打开失败: $target');
        }
      } else {
        final String lang = TranslationService.to.currentLanguage;
        final Uri withLang = _appendQueryParameter(target, 'lca_lang', lang);
        final bool ok = await launchUrl(
          withLang,
          mode: LaunchMode.inAppBrowserView,
          webOnlyWindowName: '_self',
        );
        if (!ok) appLogger.w('内部浏览器打开失败: $withLang');
      }
    } catch (e, s) {
      appLogger.e('打开卡片消息链接失败: $e', e, s);
    }
  }

  Uri _appendQueryParameter(Uri url, String key, String value) {
    return url.replace(
      queryParameters: <String, String>{...url.queryParameters, key: value},
    );
  }

  BorderRadius _buildRadius(BuildContext context) {
    final TextDirection direction = Directionality.of(context);
    final bool alignRight = direction == TextDirection.ltr ? isMine : !isMine;
    final bool tailOnStart = !alignRight;
    final Radius large = Radius.circular(16.r);
    final Radius small = Radius.circular(4.r);
    return BorderRadius.only(
      topLeft: tailOnStart ? small : large,
      topRight: tailOnStart ? large : small,
      bottomLeft: large,
      bottomRight: large,
    );
  }

  String? _decodeUtf8FromLatin1(String? value) {
    if (value == null || value.isEmpty) return value;
    try {
      return utf8.decode(latin1.encode(value));
    } catch (_) {
      return value;
    }
  }
}
